import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/shared_layout.dart';

class ProfileCreationPage extends StatefulWidget {
  const ProfileCreationPage({super.key});

  @override
  State<ProfileCreationPage> createState() => _ProfileCreationPageState();
}

class _ProfileCreationPageState extends State<ProfileCreationPage> {
  String _selectedGender = 'Male';
  int _uploadedPhotos = 0;

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      body: Column(
        children: [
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
                      top: 32.0,
                      bottom: 48.0,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => context.go('/dashboard'),
                            style: TextButton.styleFrom(
                              padding: EdgeInsets.zero,
                              minimumSize: const Size(0, 0),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                            child: const Text(
                              'Skip for Now',
                              style: TextStyle(
                                color: Color(0xFF1976D2),
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Create Pedigree Profile',
                          style: Theme.of(context).textTheme.displaySmall?.copyWith(
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'Establish a premium digital presence for your companion. Detailed lineage and health records help maintain the integrity of the Curated Lineage.',
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                color: Colors.grey.shade600,
                                height: 1.5,
                              ),
                        ),
                        const SizedBox(height: 48),

                        // Section 1: Basic Information
                        _SectionHeader(
                          title: 'Basic Information',
                          subtitle: 'The fundamental details of your pet. This will be the first impression for potential matches.',
                          step: '01',
                        ),
                        const SizedBox(height: 32),
                        const _InputField(label: 'Pet Name', placeholder: 'e.g. Apollo Von Der Heide'),
                        const SizedBox(height: 24),
                        if (isDesktop)
                          Row(
                            children: [
                              const Expanded(child: _InputField(label: 'Breed', placeholder: 'Select Breed')),
                              const SizedBox(width: 24),
                              const Expanded(child: _InputField(label: 'Age', placeholder: 'Years & Months')),
                            ],
                          )
                        else
                          const Column(
                            children: [
                              _InputField(label: 'Breed', placeholder: 'Select Breed'),
                              SizedBox(height: 24),
                              _InputField(label: 'Age', placeholder: 'Years & Months'),
                            ],
                          ),
                        const SizedBox(height: 24),
                        if (isDesktop)
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Gender',
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey.shade800),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: _GenderToggle(
                                            title: 'Male',
                                            isSelected: _selectedGender == 'Male',
                                            onTap: () => setState(() => _selectedGender = 'Male'),
                                          ),
                                        ),
                                        const SizedBox(width: 16),
                                        Expanded(
                                          child: _GenderToggle(
                                            title: 'Female',
                                            isSelected: _selectedGender == 'Female',
                                            onTap: () => setState(() => _selectedGender = 'Female'),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 24),
                              const Expanded(child: _InputField(label: 'No of Mating', placeholder: 'e.g. 0, 1, 2...')),
                            ],
                          )
                        else
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Gender',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey.shade800),
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Expanded(
                                    child: _GenderToggle(
                                      title: 'Male',
                                      isSelected: _selectedGender == 'Male',
                                      onTap: () => setState(() => _selectedGender = 'Male'),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: _GenderToggle(
                                      title: 'Female',
                                      isSelected: _selectedGender == 'Female',
                                      onTap: () => setState(() => _selectedGender = 'Female'),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              const _InputField(label: 'No of Mating', placeholder: 'e.g. 0, 1, 2...'),
                            ],
                          ),
                        const SizedBox(height: 24),
                        if (isDesktop)
                          Row(
                            children: [
                              const Expanded(child: _InputField(label: 'Location', placeholder: 'City or Zip')),
                              const SizedBox(width: 24),
                              const Expanded(child: _InputField(label: 'Owner Details', placeholder: 'Name / Contact info')),
                            ],
                          )
                        else
                          const Column(
                            children: [
                              _InputField(label: 'Location', placeholder: 'City or Zip'),
                              SizedBox(height: 24),
                              _InputField(label: 'Owner Details', placeholder: 'Name / Contact info'),
                            ],
                          ),

                        const SizedBox(height: 64),
                        const Divider(),
                        const SizedBox(height: 64),

                        // Section 2 & 3: Visual Identity
                        _SectionHeader(
                          title: 'Upload Hero Photography',
                          subtitle: 'High-end, editorial photography recommended. Minimal distractions, natural lighting.',
                          step: '02',
                        ),
                        const SizedBox(height: 32),
                        Container(
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.blue.shade100, width: 2),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Visual Identity Guide',
                                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                    ),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Profiles with high-quality, professional photography receive 4x more engagement. Avoid cluttered backgrounds or low-light shots.',
                                      style: TextStyle(color: Colors.grey.shade600, height: 1.5),
                                    ),
                                    const SizedBox(height: 16),
                                    _GuideCheck('Min. resolution 1920x1080'),
                                    const SizedBox(height: 8),
                                    _GuideCheck('Outdoor or studio lighting'),
                                    const SizedBox(height: 8),
                                    _GuideCheck('Showcase full body and face'),
                                  ],
                                ),
                              ),
                              if (isDesktop) const SizedBox(width: 32),
                              Expanded(
                                flex: 3,
                                child: InkWell(
                                  onTap: () {
                                    setState(() {
                                      _uploadedPhotos++;
                                    });
                                  },
                                  borderRadius: BorderRadius.circular(12),
                                  child: Container(
                                    height: 180,
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF7F8FA),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(color: Colors.grey.shade300, style: BorderStyle.none), // dashed ideally
                                    ),
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          Icon(Icons.cloud_upload_outlined, size: 48, color: Colors.blue.shade600),
                                          const SizedBox(height: 16),
                                          const Text(
                                            'Drag & drop or browse photos',
                                            style: TextStyle(fontWeight: FontWeight.bold),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            '$_uploadedPhotos / 5 Photos Uploaded (Min 5 required)',
                                            style: TextStyle(
                                              color: _uploadedPhotos >= 5 ? Colors.green : Colors.grey.shade600,
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 64),
                        const Divider(),
                        const SizedBox(height: 64),

                        // Section 4: Health & Lineage
                        _SectionHeader(
                          title: 'Health & Lineage',
                          subtitle: 'Detailed pedigree history and health certifications ensure professional standard matchmaking.',
                          step: '03',
                        ),
                        const SizedBox(height: 32),
                        if (isDesktop)
                          Row(
                            children: [
                              Expanded(child: _DocUploadBox(title: 'DNA Test Results', subtitle: 'Upload PDF or JPG')),
                              const SizedBox(width: 24),
                              Expanded(child: _DocUploadBox(title: 'Vaccination Records', subtitle: 'Mandatory for verification')),
                            ],
                          )
                        else
                          Column(
                            children: [
                              _DocUploadBox(title: 'DNA Test Results', subtitle: 'Upload PDF or JPG'),
                              const SizedBox(height: 24),
                              _DocUploadBox(title: 'Vaccination Records', subtitle: 'Mandatory for verification'),
                            ],
                          ),

                        const SizedBox(height: 64),
                        
                        // Submit Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _uploadedPhotos >= 5 ? () {} : null,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1976D2),
                              disabledBackgroundColor: Colors.grey.shade300,
                              padding: const EdgeInsets.symmetric(vertical: 24),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              elevation: 0,
                            ),
                            child: const Text(
                              'Establish Profile',
                              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
                            ),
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
}

class _SectionHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final String step;

  const _SectionHeader({required this.title, required this.subtitle, required this.step});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              step,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w900,
                color: Colors.blue.shade600,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Container(height: 1, color: Colors.grey.shade300),
            )
          ],
        ),
        const SizedBox(height: 16),
        Text(
          title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.5),
        ),
      ],
    );
  }
}

class _InputField extends StatelessWidget {
  final String label;
  final String placeholder;

  const _InputField({required this.label, required this.placeholder});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey.shade800),
        ),
        const SizedBox(height: 8),
        TextField(
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: TextStyle(color: Colors.grey.shade400, fontWeight: FontWeight.normal),
          ),
        ),
      ],
    );
  }
}

class _GenderToggle extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const _GenderToggle({required this.title, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        height: 52, // Match textfield approx height
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.shade50 : const Color(0xFFF3F4F5),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? Colors.blue.shade200 : Colors.transparent,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              color: isSelected ? Colors.blue.shade700 : Colors.grey.shade600,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class _GuideCheck extends StatelessWidget {
  final String text;

  const _GuideCheck(this.text);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(Icons.check_circle, size: 16, color: Colors.blue.shade600),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(color: Colors.grey.shade700, fontSize: 13, fontWeight: FontWeight.w500),
          ),
        ),
      ],
    );
  }
}

class _DocUploadBox extends StatelessWidget {
  final String title;
  final String subtitle;

  const _DocUploadBox({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.description_outlined, color: Colors.blue.shade600),
          ),
          const SizedBox(height: 16),
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 13), textAlign: TextAlign.center),
        ],
      ),
    );
  }
}
