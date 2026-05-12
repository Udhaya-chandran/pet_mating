import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/shared_layout.dart';
import '../../../../core/widgets/pet_card.dart';

class InquirySuccessPage extends StatelessWidget {
  final String petId;
  const InquirySuccessPage({super.key, required this.petId});

  @override
  Widget build(BuildContext context) {
    // Find pet name for display
    final pet = dummyPets.firstWhere(
      (p) => p.name.replaceAll(' ', '-').toLowerCase() == petId,
      orElse: () => dummyPets[0],
    );

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: const TopNavBar(activeTab: ''),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  child: Column(
                    children: [
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight,
                        ),
                        child: Center(
                          child: Container(
                            constraints: const BoxConstraints(maxWidth: 600),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 24,
                              vertical: 40,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFECFDF5),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFF10B981),
                                      width: 2,
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.check_circle,
                                    size: 80,
                                    color: Color(0xFF10B981),
                                  ),
                                ),
                                const SizedBox(height: 48),
                                Text(
                                  'Inquiry Sent Successfully',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.headlineMedium
                                      ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF1E293B),
                                      ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Your signature of interest for "${pet.name}" has been delivered to ${pet.owner}.',
                                  textAlign: TextAlign.center,
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(
                                        color: Colors.blueGrey.shade600,
                                        height: 1.5,
                                      ),
                                ),
                                const SizedBox(height: 64),
                                Column(
                                  children: [
                                    ElevatedButton(
                                      onPressed: () => context.go('/dashboard'),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color(0xFF1976D2),
                                        foregroundColor: Colors.white,
                                        minimumSize: const Size(
                                          double.infinity,
                                          56,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        elevation: 0,
                                      ),
                                      child: const Text(
                                        'Back to Dashboard',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 16),
                                    OutlinedButton(
                                      onPressed: () {
                                        context.go('/dashboard');
                                      },
                                      style: OutlinedButton.styleFrom(
                                        foregroundColor: const Color(0xFF1976D2),
                                        side: const BorderSide(
                                          color: Color(0xFF1976D2),
                                          width: 1.5,
                                        ),
                                        minimumSize: const Size(
                                          double.infinity,
                                          56,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                      ),
                                      child: const Text(
                                        'View My Inquiries',
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const AppFooter(),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
