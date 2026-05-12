import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../routes/app_router.dart';

import '../../features/pet_mating/presentation/providers/user_provider.dart';
import '../../features/pet_mating/presentation/widgets/auth_dialog.dart';

class TopNavBar extends ConsumerWidget implements PreferredSizeWidget {
  final String activeTab;
  final bool isMinimal;

  const TopNavBar({super.key, required this.activeTab, this.isMinimal = false});

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final userState = ref.watch(userProvider);

    return Container(
      width: double.infinity,
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      padding: EdgeInsets.only(left: isDesktop ? 64.0 : 16.0, right: 0),
      child: Stack(
        alignment: Alignment.centerLeft,
        children: [
          Row(
            children: [
              if (isMinimal) ...[
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
                  onPressed: () {
                    if (context.canPop()) {
                      context.pop();
                    } else {
                      context.go('/dashboard');
                    }
                  },
                ),
                const SizedBox(width: 8),
              ] else if (!isDesktop) ...[
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: const Icon(Icons.menu, size: 22),
                  color: Colors.grey.shade800,
                  onPressed: () {},
                ),
                const SizedBox(width: 10),
              ],
              Text(
                'PawsConnect',
                style: TextStyle(
                  fontSize: isDesktop ? 22 : 19,
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF1E3A8A),
                  letterSpacing: -0.5,
                ),
              ),
              if (isDesktop && !isMinimal) ...[
                const SizedBox(width: 48),
                _NavItem(
                  label: 'Dashboard',
                  isActive: activeTab == 'Dashboard',
                  path: '/dashboard',
                  ref: ref,
                ),
                const SizedBox(width: 24),
                _NavItem(
                  label: 'Favorites',
                  isActive: activeTab == 'Favorites',
                  path: '/favorites',
                  ref: ref,
                ),
                const SizedBox(width: 24),
                _NavItem(
                  label: 'Messages',
                  isActive: activeTab == 'Messages',
                  path: AppRoutes.messages,
                  ref: ref,
                ),
                const SizedBox(width: 24),
                _NavItem(
                  label: 'My Enquiries',
                  isActive: activeTab == 'My Enquiries',
                  path: AppRoutes.myEnquiries,
                  ref: ref,
                ),
                const Spacer(),
                // Container(
                //   width: 300,
                //   height: 40,
                //   decoration: BoxDecoration(
                //     color: const Color(0xFFF1F3F4),
                //     borderRadius: BorderRadius.circular(20),
                //   ),
                //   child: TextField(
                //     decoration: InputDecoration(
                //       hintText: 'Search chats...',
                //       hintStyle: TextStyle(
                //         color: Colors.grey.shade600,
                //         fontSize: 13,
                //       ),
                //       prefixIcon: Icon(
                //         Icons.search,
                //         color: Colors.grey.shade600,
                //         size: 20,
                //       ),
                //       border: InputBorder.none,
                //       contentPadding: const EdgeInsets.symmetric(vertical: 10),
                //     ),
                //   ),
                // ),
              ],
            ],
          ),
          Positioned(
            right: 8,
            top: 0,
            bottom: 0,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (userState.isAuthenticated) ...[
                  IconButton(
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      Icons.notifications,
                      color: Colors.grey.shade700,
                      size: 24,
                    ),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 16),
                  InkWell(
                    onTap: () {
                      context.go('/user-profile');
                    },
                    onDoubleTap: () {
                      // Adding a hidden logout on double tap for testing/dev
                      ref.read(userProvider.notifier).logout();
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1544005313-94ddf0286df2?q=80&w=1976&auto=format&fit=crop',
                      ),
                    ),
                  ),
                ] else ...[
                  TextButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => const AuthDialog(isSignUp: false),
                      );
                    },
                    child: Text(
                      'Sign In',
                      style: TextStyle(
                        color: Colors.grey.shade800,
                        fontWeight: FontWeight.w600,
                        fontSize: 14,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => const AuthDialog(isSignUp: true),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E3A8A),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      'Sign Up',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                      ),
                    ),
                  ),
                ],
                const SizedBox(width: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final bool isActive;
  final String path;
  final WidgetRef ref;

  const _NavItem({
    required this.label,
    required this.isActive,
    required this.path,
    required this.ref,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        final isAuthenticated = ref.read(userProvider).isAuthenticated;
        // Dashboard is public, others are protected
        if (path == '/dashboard' || isAuthenticated) {
          context.go(path);
        } else {
          showDialog(
            context: context,
            builder: (context) => const AuthDialog(isSignUp: false),
          );
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isActive ? const Color(0xFF1E3A8A) : Colors.transparent,
              width: 2,
            ),
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isActive ? const Color(0xFF1E3A8A) : Colors.grey.shade600,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class NavTab extends StatelessWidget {
  final String title;
  final bool isActive;

  const NavTab({super.key, required this.title, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: isActive ? Colors.blue.shade600 : Colors.transparent,
            width: 2,
          ),
        ),
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Text(
            title,
            style: TextStyle(
              color: isActive ? Colors.blue.shade600 : Colors.grey.shade700,
              fontWeight: isActive ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Container(
      width: MediaQuery.of(context).size.width,
      padding: EdgeInsets.only(
        left: isDesktop ? 64.0 : 16.0,
        right: isDesktop ? 8.0 : 16.0,
        top: isDesktop ? 48 : 32,
        bottom: isDesktop ? 48 : 32,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFAFAFA),
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: _buildFooterContent(context, isDesktop),
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: _buildFooterContent(context, isDesktop),
            ),
    );
  }

  List<Widget> _buildFooterContent(BuildContext context, bool isDesktop) {
    return [
      Column(
        crossAxisAlignment: isDesktop
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        children: [
          Text(
            'PawsConnect',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w800,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'ELITE MATCHMAKING FOR PEDIGREE LINEAGES',
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 10,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
            textAlign: isDesktop ? TextAlign.left : TextAlign.center,
          ),
        ],
      ),
      if (!isDesktop) const SizedBox(height: 24),
      Wrap(
        spacing: 32,
        runSpacing: 16,
        alignment: WrapAlignment.center,
        children: const [
          FooterLink('ABOUT'),
          FooterLink('TERMS'),
          FooterLink('PRIVACY'),
          FooterLink('SUPPORT'),
        ],
      ),
      if (!isDesktop) const SizedBox(height: 24),
      Text(
        '© 2024 PAWSCONNECT ELITE. ALL RIGHTS RESERVED.',
        style: TextStyle(
          color: Colors.grey.shade500,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 1,
        ),
        textAlign: isDesktop ? TextAlign.right : TextAlign.center,
      ),
    ];
  }
}

class FooterLink extends StatelessWidget {
  final String title;

  const FooterLink(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: TextStyle(
        color: Colors.grey.shade600,
        fontWeight: FontWeight.bold,
        fontSize: 12,
        letterSpacing: 1,
      ),
    );
  }
}
