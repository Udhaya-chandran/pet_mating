import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TopNavBar extends StatelessWidget implements PreferredSizeWidget {
  final String activeTab;

  const TopNavBar({super.key, required this.activeTab});

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Container(
      width: double.infinity,
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
      ),
      padding: EdgeInsets.only(
        left: isDesktop ? 64.0 : 16.0,
        right: 0,
      ),
      child: Stack(
        children: [
          Row(
            children: [
              if (!isDesktop) ...[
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
              if (isDesktop) ...[
                const SizedBox(width: 48),
                _NavItem(
                  label: 'Dashboard',
                  isActive: activeTab == 'Dashboard',
                  path: '/dashboard',
                ),
                const SizedBox(width: 24),
                _NavItem(
                  label: 'Favorites',
                  isActive: activeTab == 'Favorites',
                  path: '/favorites',
                ),
                const SizedBox(width: 24),
                _NavItem(
                  label: 'Messages',
                  isActive: activeTab == 'Messages',
                  path: '/dashboard',
                ),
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
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    Icons.notifications_none,
                    color: Colors.grey.shade700,
                    size: 22,
                  ),
                  onPressed: () {},
                ),
                const SizedBox(width: 12),
                InkWell(
                  onTap: () {
                    context.go('/user-profile');
                  },
                  borderRadius: BorderRadius.circular(16),
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.blue.shade100,
                    child: Icon(
                      Icons.person,
                      size: 18,
                      color: Colors.blue.shade700,
                    ),
                  ),
                ),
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

  const _NavItem({
    required this.label,
    required this.isActive,
    required this.path,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => context.go(path),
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
