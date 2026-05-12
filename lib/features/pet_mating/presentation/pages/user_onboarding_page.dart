import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/widgets/shared_layout.dart';

class UserOnboardingPage extends ConsumerStatefulWidget {
  final String? initialEmail;
  final String? initialName;

  const UserOnboardingPage({super.key, this.initialEmail, this.initialName});

  @override
  ConsumerState<UserOnboardingPage> createState() => _UserOnboardingPageState();
}

class _UserOnboardingPageState extends ConsumerState<UserOnboardingPage> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  final TextEditingController _numberController = TextEditingController();
  final TextEditingController _aadharController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _countryController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _numberController.dispose();
    _aadharController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_nameController.text.isEmpty ||
        _numberController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _addressController.text.isEmpty ||
        _cityController.text.isEmpty ||
        _stateController.text.isEmpty ||
        _countryController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all mandatory fields')),
      );
      return;
    }
    
    // In a real app we'd save this to the UserNotifier or DB
    context.go('/profile'); // Proceed to pet details
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;
    
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Column(
        children: [
          const TopNavBar(activeTab: '', isMinimal: true),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(maxWidth: 800),
                    padding: EdgeInsets.only(
                      left: isDesktop ? 48.0 : 24.0,
                      right: isDesktop ? 48.0 : 24.0,
                      top: 48.0,
                      bottom: 64.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Owner Details',
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Before creating a profile for your pet, we need your verified contact details to maintain the integrity of our platform.',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.grey.shade600,
                                height: 1.5,
                              ),
                        ),
                        const SizedBox(height: 48),

                        _buildInputField('Full Name *', _nameController, hint: 'Alexander Sterling'),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(child: _buildInputField('Email Address *', _emailController, enabled: false)),
                            const SizedBox(width: 24),
                            Expanded(child: _buildInputField('Phone Number *', _numberController, hint: '+1 234 567 8900')),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _buildInputField('Aadhar Number (Optional)', _aadharController, hint: 'xxxx xxxx xxxx'),
                        const SizedBox(height: 24),
                        
                        const Divider(height: 64),
                        const Text('Location Details', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 24),
                        
                        _buildInputField('Address *', _addressController, hint: 'Street Address'),
                        const SizedBox(height: 24),
                        Row(
                          children: [
                            Expanded(child: _buildInputField('City *', _cityController, hint: 'E.g. New York')),
                            const SizedBox(width: 24),
                            Expanded(child: _buildInputField('State / Province *', _stateController, hint: 'E.g. NY')),
                          ],
                        ),
                        const SizedBox(height: 24),
                        _buildInputField('Country *', _countryController, hint: 'E.g. United States'),

                        const SizedBox(height: 64),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _submit,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1976D2),
                              padding: const EdgeInsets.symmetric(vertical: 24),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 0,
                            ),
                            child: const Text('Continue to Pet Details', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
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

  Widget _buildInputField(String label, TextEditingController controller, {String? hint, bool enabled = true}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey.shade800),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          enabled: enabled,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey.shade400),
            filled: true,
            fillColor: enabled ? Colors.white : Colors.grey.shade100,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade200),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey.shade200),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF1976D2), width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
