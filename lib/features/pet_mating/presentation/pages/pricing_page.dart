import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/user_provider.dart';

class PricingPage extends ConsumerWidget {
  const PricingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final screenWidth = MediaQuery.of(context).size.width;
    final isDesktop = screenWidth > 900;
    
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC), // Ultra Light Grey/White
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1E293B)),
          onPressed: () => context.pop(),
        ),
        title: const Text('PawsConnect', style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold)),
        centerTitle: false,
        actions: const [
          SizedBox(width: 24),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 64),
            // Header
            Text(
              'Elevate Your Lineage',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.displaySmall?.copyWith(
                    color: const Color(0xFF1E293B),
                    fontWeight: FontWeight.bold,
                    letterSpacing: -1,
                  ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'Choose the perfect tier for your breeding program. From hobbyist starts to elite\nprofessional management, PawsConnect grows with your passion.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.blueGrey.shade600,
                      height: 1.5,
                    ),
              ),
            ),
            const SizedBox(height: 64),
            
            // Tier Cards
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isDesktop ? screenWidth * 0.1 : 20),
              child: isDesktop 
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: _buildPlans(context, ref),
                  )
                : Column(
                    children: _buildPlans(context, ref),
                  ),
            ),
                
            const SizedBox(height: 80),
            
            // Feature Comparison Table
            _buildComparisonSection(context),
            
            const SizedBox(height: 80),
            
            // FAQ & Support
            _buildFAQSection(context),
            
            const SizedBox(height: 80),
            
            // Footer
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildPlans(BuildContext context, WidgetRef ref) {
    return [
      _PricingCard(
        title: 'BASIC PLAN',
        subtitle: 'LAUNCH OFFER',
        price: '99',
        originalPrice: '499',
        duration: '7 Days',
        features: ['Unlimited accesses'],
        onSelect: () => _handlePurchase(context, ref),
      ),
      const SizedBox(width: 24, height: 24),
      _PricingCard(
        title: 'GOLD PLAN',
        subtitle: 'LAUNCH OFFER',
        price: '399',
        originalPrice: '1899',
        duration: '60 Days',
        isHighlighted: true,
        features: ['Profile highlight', 'Unlimited'],
        onSelect: () => _handlePurchase(context, ref),
      ),
      const SizedBox(width: 24, height: 24),
      _PricingCard(
        title: 'STANDARD PLAN',
        subtitle: 'LAUNCH OFFER',
        price: '199',
        originalPrice: '1399',
        duration: '30 Days',
        features: ['Profile highlight', 'Unlimited profile'],
        onSelect: () => _handlePurchase(context, ref),
      ),
    ];
  }

  void _handlePurchase(BuildContext context, WidgetRef ref) {
    ref.read(userProvider.notifier).setPremium(true);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Welcome to Premium Membership!')),
    );
    context.pop();
  }

  Widget _buildComparisonSection(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 1000),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const Text('Feature Comparison', style: TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 32),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10)],
            ),
            child: Column(
              children: [
                _tableHeader(),
                _tableRow('Active Listings', '2', 'Unlimited', 'Unlimited'),
                _tableRow('Profile Highlights', '✗', '✓', '✓'),
                _tableRow('Direct Messaging', '✓', '✓', '✓'),
                _tableRow('Validity Period', '7 Days', '30 Days', '60 Days'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Color(0xFFF8FAFC),
        borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
      ),
      child: const Row(
        children: [
          Expanded(flex: 2, child: Text('Feature', style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF64748B)))),
          Expanded(child: Text('Basic', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF64748B)))),
          Expanded(child: Text('Standard', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF64748B)))),
          Expanded(child: Text('Gold', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFB45309)))),
        ],
      ),
    );
  }

  Widget _tableRow(String feature, String v1, String v2, String v3) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade100)),
      ),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(feature, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w500))),
          Expanded(child: Text(v1, textAlign: TextAlign.center, style: TextStyle(color: v1 == '✗' ? Colors.grey : const Color(0xFF1E293B)))),
          Expanded(child: Text(v2, textAlign: TextAlign.center, style: TextStyle(color: v2 == '✗' ? Colors.grey : const Color(0xFF1E293B)))),
          Expanded(child: Text(v3, textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold))),
        ],
      ),
    );
  }

  Widget _buildFAQSection(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    return Container(
      constraints: const BoxConstraints(maxWidth: 1000),
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: isDesktop 
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Still have questions box
              Expanded(
                child: _buildConciergeBox(),
              ),
              const SizedBox(width: 40),
              // FAQ list
              Expanded(
                child: _buildFAQItems(),
              ),
            ],
          )
        : Column(
            children: [
              _buildConciergeBox(),
              const SizedBox(height: 48),
              _buildFAQItems(),
            ],
          ),
    );
  }

  Widget _buildConciergeBox() {
    return Container(
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: const Color(0xFF2563EB),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Still have questions?', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 16),
          const Text(
            'Our dedicated concierge team is available 24/7 to help you find the right lineage management plan.',
            style: TextStyle(color: Colors.white70, height: 1.5),
          ),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {},
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: const Color(0xFF2563EB),
              minimumSize: const Size(160, 48),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Contact Sales', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildFAQItems() {
    return Column(
      children: [
        _faqItem('Can I switch plans later?', 'Yes, you can upgrade or downgrade your plan at any time. Changes will be reflected in your next billing cycle.'),
        const SizedBox(height: 24),
        _faqItem('What are Verified Badges?', 'Verified Badges are awarded to breeders who provide documented proof of health clearances and genetic testing for their pets.'),
      ],
    );
  }

  Widget _faqItem(String q, String a) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(q, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 12),
        Text(a, style: TextStyle(color: Colors.blueGrey.shade600, height: 1.5)),
      ],
    );
  }

  Widget _buildFooter(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade100)),
      ),
      child: isDesktop 
        ? const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('PAWSCONNECT ELITE', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1, color: Color(0xFF1E293B))),
              Row(
                children: [
                  _FooterLink(title: 'ABOUT'),
                  _FooterLink(title: 'TERMS'),
                  _FooterLink(title: 'PRIVACY'),
                  _FooterLink(title: 'SUPPORT'),
                ],
              ),
              Text('© 2024 PAWSCONNECT ELITE. ALL RIGHTS RESERVED.', style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
            ],
          )
        : Column(
            children: [
              const Text('PAWSCONNECT ELITE', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1, color: Color(0xFF1E293B))),
              const SizedBox(height: 24),
              const Wrap(
                alignment: WrapAlignment.center,
                spacing: 16,
                runSpacing: 8,
                children: [
                  _FooterLink(title: 'ABOUT'),
                  _FooterLink(title: 'TERMS'),
                  _FooterLink(title: 'PRIVACY'),
                  _FooterLink(title: 'SUPPORT'),
                ],
              ),
              const SizedBox(height: 24),
              const Text('© 2024 PAWSCONNECT ELITE. ALL RIGHTS RESERVED.', style: TextStyle(fontSize: 10, color: Color(0xFF94A3B8))),
            ],
          ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String title;
  const _FooterLink({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: Color(0xFF64748B))),
    );
  }
}

class _PricingCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final String? originalPrice;
  final String duration;
  final List<String> features;
  final VoidCallback onSelect;
  final bool isHighlighted;

  const _PricingCard({
    required this.title,
    required this.subtitle,
    required this.price,
    this.originalPrice,
    required this.duration,
    required this.features,
    required this.onSelect,
    this.isHighlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isHighlighted ? const Color(0xFFF97316) : Colors.grey.shade200,
          width: isHighlighted ? 2 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isHighlighted) ...[
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                margin: const EdgeInsets.only(bottom: 24),
                decoration: BoxDecoration(
                  color: const Color(0xFFF97316),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text('MOST POPULAR', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
          Text(title, style: TextStyle(color: Colors.blueGrey.shade600, fontWeight: FontWeight.w600, fontSize: 12)),
          const SizedBox(height: 8),
          Text(subtitle, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w800, fontSize: 14)),
          const SizedBox(height: 32),
          if (originalPrice != null)
            Text(
              '₹$originalPrice',
              style: TextStyle(
                color: Colors.blueGrey.shade300,
                fontSize: 18,
                decoration: TextDecoration.lineThrough,
              ),
            ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('₹', style: TextStyle(color: Color(0xFF1E293B), fontSize: 24, fontWeight: FontWeight.bold)),
                Text(price, style: const TextStyle(color: Color(0xFF1E293B), fontSize: 44, fontWeight: FontWeight.bold, height: 1)),
                Padding(
                  padding: const EdgeInsets.only(top: 24, left: 4),
                  child: Text(' / $duration', style: TextStyle(color: Colors.blueGrey.shade400, fontSize: 14)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          ...features.map((f) => Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                Icon(
                  isHighlighted ? Icons.stars : Icons.check_circle, 
                  color: isHighlighted ? const Color(0xFFF97316) : const Color(0xFF2563EB), 
                  size: 20
                ),
                const SizedBox(width: 12),
                Expanded(child: Text(f, style: const TextStyle(color: Color(0xFF475569), fontSize: 14, fontWeight: FontWeight.w500))),
              ],
            ),
          )),
          const SizedBox(height: 48),
          ElevatedButton(
            onPressed: onSelect,
            style: ElevatedButton.styleFrom(
              backgroundColor: isHighlighted ? const Color(0xFFF97316) : const Color(0xFFF1F5F9),
              foregroundColor: isHighlighted ? Colors.white : const Color(0xFF475569),
              minimumSize: const Size(double.infinity, 56),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text(
              isHighlighted ? 'Upgrade to Gold' : (title.contains('BASIC') ? 'Get Started' : 'Choose Standard'),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
