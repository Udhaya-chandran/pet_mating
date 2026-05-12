import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/shared_layout.dart';
import '../../../../core/widgets/pet_card.dart';
import '../providers/user_provider.dart';
import '../../../../core/routes/app_router.dart';
import '../widgets/auth_dialog.dart';

class PetDetailsPage extends ConsumerWidget {
  final String petId;
  final bool showInterestActions;

  const PetDetailsPage({
    super.key, 
    required this.petId, 
    this.showInterestActions = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    // For now using dummy data, in a real app we would fetch by petId
    final pet = dummyPets[0]; 

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const TopNavBar(activeTab: '', isMinimal: true),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  if (isDesktop)
                    _buildDesktopLayout(context, ref, pet)
                  else
                    _buildMobileLayout(context, ref, pet),
                  const AppFooter(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context, WidgetRef ref, PetData pet) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(maxWidth: 1400),
      padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 64),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Left: Hero image (Sticky-like)
          Expanded(
            flex: 5,
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(32),
                  child: Image.network(
                    pet.imageUrl,
                    height: 600,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 24),
                _buildImageGallery(),
              ],
            ),
          ),
          const SizedBox(width: 64),
          // Right: Details
          Expanded(
            flex: 6,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context, pet),
                if (showInterestActions) ...[
                  const SizedBox(height: 48),
                  _buildMatchCard(context, ref),
                ],
                const SizedBox(height: 48),
                _buildLineage(context),
                const SizedBox(height: 48),
                _buildHealthProfile(context),
                const SizedBox(height: 48),
                _buildTemperament(context),
                const SizedBox(height: 48),
                _buildFullHistory(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context, WidgetRef ref, PetData pet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Image.network(
          pet.imageUrl,
          width: double.infinity,
          height: 400,
          fit: BoxFit.cover,
        ),
        Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context, pet),
              if (showInterestActions) ...[
                const SizedBox(height: 32),
                _buildMatchCard(context, ref),
              ],
              const SizedBox(height: 32),
              _buildLineage(context),
              const SizedBox(height: 32),
              _buildHealthProfile(context),
              const SizedBox(height: 32),
              _buildTemperament(context),
              const SizedBox(height: 32),
              _buildFullHistory(context),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context, PetData pet) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF1976D2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'BREEDER',
                style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Jonathan Sterling',
              style: TextStyle(color: Colors.grey.shade600, fontWeight: FontWeight.w600, fontSize: 14),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          pet.name,
          style: Theme.of(context).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w900, color: Colors.black87),
        ),
        const SizedBox(height: 8),
        Text(
          '${pet.breed} • ${pet.age} Old',
          style: TextStyle(color: Colors.blue.shade700, fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }

  Widget _buildMatchCard(BuildContext context, WidgetRef ref) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F9FB),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.blue.shade50),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: const Text(
                  '98%',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900, color: Color(0xFF1976D2)),
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Match Compatibility',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Based on pedigree overlap and health markers.',
                      style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
                    ),
                  ],
                ),
              ),
              if (isDesktop) ...[
                const SizedBox(width: 24),
                _buildInterestButton(context, ref),
              ],
            ],
          ),
          if (!isDesktop) ...[
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: _buildInterestButton(context, ref),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildInterestButton(BuildContext context, WidgetRef ref) {
    return ElevatedButton(
      onPressed: () {
        final user = ref.read(userProvider);
        if (!user.isAuthenticated) {
          showDialog(
            context: context,
            builder: (context) => const AuthDialog(isSignUp: true),
          );
          return;
        }

        if (user.isPremium) {
          context.push(AppRoutes.inquirySuccess(petId));
        } else {
          context.push(AppRoutes.pricing);
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF1976D2),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 0,
      ),
      child: const Text('Express Interest', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
    );
  }

  Widget _buildLineage(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Lineage & Pedigree', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Text(
          'Morgan descends from the prestigious "Sun-Kissed" line, known for their exceptional temperament and dense golden coats. His sire was a 3-time Best in Show winner, and his dam holds Master Hunter titles.',
          style: TextStyle(color: Colors.grey.shade700, height: 1.6, fontSize: 15),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            _buildParentsCard('Sire', 'Apollo VII'),
            const SizedBox(width: 16),
            _buildParentsCard('Dam', 'Belle Aurora'),
          ],
        ),
      ],
    );
  }

  Widget _buildParentsCard(String label, String name) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade200),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label.toUpperCase(), style: TextStyle(color: Colors.grey.shade500, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1)),
            const SizedBox(height: 4),
            Text(name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthProfile(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Health Profile', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        _buildHealthItem('OFA Hips: Excellent'),
        _buildHealthItem('OFA Elbows: Normal'),
        _buildHealthItem('DNA Tested: All Clear'),
      ],
    );
  }

  Widget _buildHealthItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        children: [
          const Icon(Icons.verified, color: Color(0xFF2E7D32), size: 20),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildTemperament(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Temperament', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Text(
          'A classic Golden personality—eager to please, patient with children, and highly intelligent. Excellent focus during working tasks.',
          style: TextStyle(color: Colors.grey.shade700, height: 1.6, fontSize: 15),
        ),
      ],
    );
  }

  Widget _buildFullHistory(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('A History of Excellence', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        Text(
          "Valiant Champion Morgan isn't just a stud dog; he's the heart of our breeding program. Raised in a home environment with three other retrievers and a variety of smaller pets, Morgan has developed an impeccable social foundation. \n\nWe prioritize selective breeding to ensure the health and longevity of the breed. Morgan is available for approved females only, with a requirement for health clearances.",
          style: TextStyle(color: Colors.grey.shade700, height: 1.6, fontSize: 15),
        ),
      ],
    );
  }

  Widget _buildImageGallery() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(4, (index) => 
        Container(
          width: 120,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            color: Colors.grey.shade100,
            image: const DecorationImage(
              image: NetworkImage('https://images.dog.ceo/breeds/retriever-golden/n02099601_3004.jpg'),
              fit: BoxFit.cover,
            ),
          ),
        )
      ),
    );
  }
}
