import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/shared_layout.dart';
import '../../../../core/widgets/pet_card.dart';
import '../providers/favorites_provider.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    final favoritedNames = ref.watch(favoritesProvider);
    
    // Filter dummy pets to show only favorited ones
    final favoritePets = dummyPets.where((pet) => favoritedNames.contains(pet.name)).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: const TopNavBar(activeTab: 'Favorites'),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Center(
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(maxWidth: 1400),
                      padding: EdgeInsets.only(
                        left: isDesktop ? 48.0 : 16.0,
                        right: isDesktop ? 48.0 : 16.0,
                        top: 32.0,
                        bottom: 20.0,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'My Curated Favorites',
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Your personal collection of premium champion lineages.',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.grey.shade700,
                              ),
                        ),
                        const SizedBox(height: 24),
                        
                        if (favoritePets.isEmpty)
                          _buildEmptyState(context)
                        else
                          GridView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: isDesktop ? 3 : 1,
                              childAspectRatio: isDesktop ? 0.85 : 0.8,
                              crossAxisSpacing: 24,
                              mainAxisSpacing: 32,
                            ),
                            itemCount: favoritePets.length,
                            itemBuilder: (context, index) {
                              return PetCard(pet: favoritePets[index]);
                            },
                          ),
                      ],
                      ),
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

  Widget _buildEmptyState(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: isDesktop ? 80.0 : 40.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.favorite_border, size: 80, color: Colors.grey.shade300),
            const SizedBox(height: 24),
            Text(
              'No Saved Lineages Yet',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: Colors.grey.shade400,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Text(
              'Heart your top choices on the dashboard to build your curated collection.',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade500, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
