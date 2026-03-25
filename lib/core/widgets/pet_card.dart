import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/pet_mating/presentation/providers/favorites_provider.dart';
import '../routes/app_router.dart';

class PetData {
  final String name;
  final String breed;
  final String imageUrl;
  final String location;
  final String age;
  final String gender;
  final String owner;
  final String? badge;

  const PetData({
    required this.name,
    required this.breed,
    required this.imageUrl,
    required this.location,
    required this.age,
    required this.gender,
    required this.owner,
    this.badge,
  });
}

class PetCard extends ConsumerWidget {
  final PetData pet;
  final bool showInterestButton;

  const PetCard({
    super.key,
    required this.pet,
    this.showInterestButton = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);
    final isFavorite = favorites.contains(pet.name);

    return InkWell(
      onTap: () {
        final petId = pet.name.toLowerCase().replaceAll(' ', '-');
        final hideInterest = !showInterestButton;
        context.push('/pet/$petId?hideInterest=$hideInterest');
      },
      borderRadius: BorderRadius.circular(24),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 24,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Image Section
            Expanded(
              flex: 5,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    pet.imageUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: Colors.grey.shade200,
                      child: const Center(
                        child: Icon(Icons.pets, color: Colors.grey, size: 48),
                      ),
                    ),
                  ),
                  if (pet.badge != null)
                    Positioned(
                      top: 16,
                      left: 16,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1976D2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.workspace_premium, color: Colors.white, size: 12),
                            const SizedBox(width: 4),
                            Text(
                              pet.badge!.toUpperCase(),
                              style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                            ),
                          ],
                        ),
                      ),
                    ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      decoration: BoxDecoration(
                        color: pet.gender == 'MALE' 
                            ? const Color(0xFFD0E4FF).withValues(alpha: 0.95)
                            : const Color(0xFFFFD9E2).withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        pet.gender,
                        style: TextStyle(
                          color: pet.gender == 'MALE' ? const Color(0xFF004A99) : const Color(0xFFB0003A),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            // Details Section
            Expanded(
              flex: 4,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(
                            pet.name,
                            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.black87),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        IconButton(
                          onPressed: () => ref.read(favoritesProvider.notifier).toggle(pet.name),
                          icon: Icon(
                            isFavorite ? Icons.favorite : Icons.favorite_border,
                            color: isFavorite ? const Color(0xFFE53935) : Colors.grey.shade300,
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      pet.breed,
                      style: const TextStyle(color: Color(0xFF1976D2), fontWeight: FontWeight.w700, fontSize: 13),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey.shade500),
                        const SizedBox(width: 4),
                        Text(pet.age, style: TextStyle(color: Colors.grey.shade700, fontSize: 12, fontWeight: FontWeight.w500)),
                        const SizedBox(width: 12),
                        Icon(Icons.location_on_outlined, size: 14, color: Colors.grey.shade500),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            pet.location, 
                            style: TextStyle(color: Colors.grey.shade700, fontSize: 12, fontWeight: FontWeight.w500),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          )
                        ),
                      ],
                    ),
                    if (showInterestButton) ...[
                      const Spacer(),
                      InkWell(
                        onTap: () {
                          final petId = pet.name.toLowerCase().replaceAll(' ', '-');
                          context.push(AppRoutes.petDetails(petId));
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF0F4F8),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text(
                              'View Profile',
                              style: TextStyle(color: Color(0xFF1976D2), fontWeight: FontWeight.bold, fontSize: 13),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Global Dummy Data
const dummyPets = [
  PetData(name: 'Apollo Von Der Heide', breed: 'Golden Retriever', imageUrl: 'https://images.dog.ceo/breeds/retriever-golden/n02099601_3004.jpg', location: 'Munich, DE', age: '3 Years', gender: 'MALE', owner: 'Jonathan Sterling', badge: 'CHAMPION BLOODLINE'),
  PetData(name: 'Luna Pearl', breed: 'French Bulldog', imageUrl: 'https://images.dog.ceo/breeds/bulldog-french/n02108915_6164.jpg', location: 'Paris, FR', age: '2 Years', gender: 'FEMALE', owner: 'Marie Lefebvre', badge: null),
  PetData(name: 'Baron K9', breed: 'German Shepherd', imageUrl: 'https://images.dog.ceo/breeds/germanshepherd/n02106662_13912.jpg', location: 'Berlin, DE', age: '4 Years', gender: 'MALE', owner: 'Hans Müller', badge: 'SHOW QUALITY'),
  PetData(name: 'Aurora Borealis', breed: 'Siberian Husky', imageUrl: 'https://images.dog.ceo/breeds/husky/n02110185_10047.jpg', location: 'Oslo, NO', age: '2.5 Years', gender: 'FEMALE', owner: 'Erik Johansen', badge: null),
  PetData(name: 'Copper Hunter', breed: 'Beagle', imageUrl: 'https://images.dog.ceo/breeds/beagle/n02088364_1639.jpg', location: 'London, UK', age: '5 Years', gender: 'MALE', owner: 'Abigail Thorne', badge: null),
  PetData(name: 'Snowy Marshmallow', breed: 'Samoyed', imageUrl: 'https://images.dog.ceo/breeds/samoyed/n02111889_2224.jpg', location: 'Zurich, CH', age: '1.5 Years', gender: 'FEMALE', owner: 'Stefan Weber', badge: 'ELITE PEDIGREE'),
];
