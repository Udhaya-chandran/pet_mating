import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/shared_layout.dart';
import '../../../../core/routes/app_router.dart';
import '../../../../core/widgets/pet_card.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Column(
        children: [
          const TopNavBar(activeTab: ''),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 1000),
                    padding: EdgeInsets.symmetric(
                      horizontal: isDesktop ? 48.0 : 24.0,
                      vertical: 48.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header / Customer Info
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.blue.shade100,
                              child: Icon(Icons.person, size: 48, color: Colors.blue.shade700),
                            ),
                            const SizedBox(width: 24),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  if (isDesktop)
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            'Alexander Sterling',
                                            style: textTheme.headlineMedium?.copyWith(
                                              fontWeight: FontWeight.bold,
                                              color: Colors.black87,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        _buildMatchRateBadge(),
                                      ],
                                    )
                                  else
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Alexander Sterling',
                                          style: textTheme.headlineMedium?.copyWith(
                                            fontWeight: FontWeight.bold,
                                            color: Colors.black87,
                                          ),
                                        ),
                                        const SizedBox(height: 12),
                                        _buildMatchRateBadge(),
                                      ],
                                    ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Dedicated to the preservation and perfection of champion-line Golden Retrievers and Border Collies. With over 15 years of curated lineage management, we focus on health, temperament, and the editorial beauty of our breeds. Based in the rolling hills of Oxfordshire.',
                                    style: textTheme.bodyLarge?.copyWith(
                                      color: Colors.grey.shade600,
                                      height: 1.6,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 64),
                        const Divider(),
                        const SizedBox(height: 48),

                        // Added Pets
                        if (isDesktop)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'My Registered Lineage',
                                style: textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              _buildAddEntryButton(context),
                            ],
                          )
                        else
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'My Registered Lineage',
                                style: textTheme.headlineSmall?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                              const SizedBox(height: 16),
                              SizedBox(
                                width: double.infinity,
                                child: _buildAddEntryButton(context),
                              ),
                            ],
                          ),
                        const SizedBox(height: 24),
                        Wrap(
                          spacing: 24,
                          runSpacing: 24,
                          children: [
                            SizedBox(
                              width: isDesktop ? 280 : double.infinity,
                              height: 320,
                              child: PetCard(
                                pet: dummyPets[0], // "Apollo Von Der Heide"
                                showInterestButton: false,
                              ),
                            ),
                            SizedBox(
                              width: isDesktop ? 280 : double.infinity,
                              height: 320,
                              child: PetCard(
                                pet: dummyPets[1], // "Luna Pearl"
                                showInterestButton: false,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 64),
                        const Divider(),
                        const SizedBox(height: 48),

                        // Account Management
                        Text(
                          'Account Management',
                          style: textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 24),
                        _AccountToggleRow(
                          title: 'Visible to verified partners',
                          subtitle: 'Only premium users can view full lineage',
                          initialValue: true,
                        ),
                        const SizedBox(height: 16),
                        _AccountToggleRow(
                          title: 'Match Alerts',
                          subtitle: 'Instant updates for new potential sires',
                          initialValue: true,
                        ),
                        const SizedBox(height: 32),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                            decoration: BoxDecoration(
                              color: const Color(0xFF191C1D),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: isDesktop 
                              ? Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: _buildMembershipContent(),
                                )
                              : Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: _buildMembershipContent(isMobile: true),
                                ),
                          ),
                      ],
                    ),
                  ),
                  const AppFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMatchRateBadge() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F5E9),
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.stars, color: Color(0xFF2E7D32), size: 16),
          SizedBox(width: 8),
          Text(
            '98% Match Rate',
            style: TextStyle(
              color: Color(0xFF2E7D32),
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAddEntryButton(BuildContext context) {
    return TextButton.icon(
      onPressed: () {
        context.push(AppRoutes.profile);
      },
      icon: const Icon(Icons.add_circle_outline, color: Color(0xFF1976D2)),
      label: const Text(
        'Add New Entry',
        style: TextStyle(
          color: Color(0xFF1976D2),
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      ),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        backgroundColor: Colors.blue.shade50,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }

  List<Widget> _buildMembershipContent({bool isMobile = false}) {
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Elite Membership',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Renews Dec 20, 2024',
            style: TextStyle(
              color: Colors.grey.shade400,
              fontSize: 13,
            ),
          ),
        ],
      ),
      if (isMobile) const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFFD4AF37), // Elite Gold
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Text(
          'ACTIVE',
          style: TextStyle(
            color: Colors.white,
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 1,
          ),
        ),
      ),
    ];
  }
}


class _AccountToggleRow extends StatefulWidget {
  final String title;
  final String subtitle;
  final bool initialValue;

  const _AccountToggleRow({
    required this.title,
    required this.subtitle,
    required this.initialValue,
  });

  @override
  State<_AccountToggleRow> createState() => _AccountToggleRowState();
}

class _AccountToggleRowState extends State<_AccountToggleRow> {
  late bool _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  widget.subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: _value,
            onChanged: (val) {
              setState(() {
                _value = val;
              });
            },
            activeThumbColor: const Color(0xFF1976D2),
          ),
        ],
      ),
    );
  }
}
