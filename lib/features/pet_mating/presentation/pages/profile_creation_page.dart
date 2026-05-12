import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/widgets/shared_layout.dart';

class ProfileCreationPage extends StatefulWidget {
  const ProfileCreationPage({super.key});

  @override
  State<ProfileCreationPage> createState() => _ProfileCreationPageState();
}

class _ProfileCreationPageState extends State<ProfileCreationPage> {
  String? _selectedCategory;
  String? _selectedBreed;
  String? _selectedGender;
  bool _hasChampionships = false;
  String? _selectedPlace;
  int _uploadedPhotos = 0;
  bool _hasVideo = false;

  final Map<String, List<String>> _breedsByCategory = {
    'Dog': ['Golden Retriever', 'German Shepherd', 'Bulldog', 'Poodle', 'Siberian Husky'],
    'Cat': ['Persian', 'Maine Coon', 'Siamese', 'Ragdoll', 'Bengal'],
    'Exotic': ['Tiger', 'Lion', 'Leopard', 'Panther', 'Iguana'],
    'Bird': ['Macaw', 'Parrot', 'Cockatoo', 'Peacock'],
  };
  final List<String> _genders = ['Male', 'Female'];
  final List<String> _places = ['1st Place', '2nd Place', 'Runner Up', 'Winner'];

  void _submit() {
    if (_uploadedPhotos < 3) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('At least 3 pet photos are required.')),
      );
      return;
    }
    context.go('/dashboard');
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
                    constraints: const BoxConstraints(maxWidth: 900),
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
                          'Create Pet Profile',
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
                        const _SectionHeader(
                          title: 'Basic Information',
                          subtitle: 'The fundamental details of your pet. This will be the first impression for potential matches.',
                          step: '01',
                        ),
                        const SizedBox(height: 32),
                        const _InputField(label: 'Pet Name *', placeholder: 'e.g. Apollo Von Der Heide'),
                        const SizedBox(height: 24),
                        if (isDesktop)
                          Row(
                            children: [
                              Expanded(
                                child: _buildDropdown(
                                  label: 'Category *',
                                  value: _selectedCategory,
                                  items: _breedsByCategory.keys.toList(),
                                  onChanged: (val) {
                                    setState(() {
                                      _selectedCategory = val;
                                      _selectedBreed = null;
                                    });
                                  },
                                ),
                              ),
                              const SizedBox(width: 24),
                              Expanded(
                                child: _buildDropdown(
                                  label: 'Breed *',
                                  value: _selectedBreed,
                                  items: _selectedCategory != null ? _breedsByCategory[_selectedCategory]! : [],
                                  onChanged: (val) => setState(() => _selectedBreed = val),
                                ),
                              ),
                            ],
                          )
                        else
                          Column(
                            children: [
                              _buildDropdown(
                                label: 'Category *',
                                value: _selectedCategory,
                                items: _breedsByCategory.keys.toList(),
                                onChanged: (val) {
                                  setState(() {
                                    _selectedCategory = val;
                                    _selectedBreed = null;
                                  });
                                },
                              ),
                              const SizedBox(height: 24),
                              _buildDropdown(
                                label: 'Breed *',
                                value: _selectedBreed,
                                items: _selectedCategory != null ? _breedsByCategory[_selectedCategory]! : [],
                                onChanged: (val) => setState(() => _selectedBreed = val),
                              ),
                            ],
                          ),
                        const SizedBox(height: 24),
                        if (isDesktop)
                          Row(
                            children: [
                              Expanded(child: const _InputField(label: 'Age *', placeholder: 'Years & Months (e.g. 2 Years 3 Months)')),
                              const SizedBox(width: 24),
                              Expanded(
                                child: _buildDropdown(
                                  label: 'Gender *',
                                  value: _selectedGender,
                                  items: _genders,
                                  onChanged: (val) => setState(() => _selectedGender = val),
                                ),
                              ),
                            ],
                          )
                        else
                          Column(
                            children: [
                              const _InputField(label: 'Age *', placeholder: 'Years & Months'),
                              const SizedBox(height: 24),
                              _buildDropdown(
                                label: 'Gender *',
                                value: _selectedGender,
                                items: _genders,
                                onChanged: (val) => setState(() => _selectedGender = val),
                              ),
                            ],
                          ),
                        const SizedBox(height: 24),
                        const SizedBox(
                          width: double.infinity,
                          child: _InputField(label: 'Number of Mating (Optional)', placeholder: 'e.g. 0, 1, 2...'),
                        ),

                        const SizedBox(height: 64),
                        const Divider(),
                        const SizedBox(height: 64),

                        // Section 2: Media
                        const _SectionHeader(
                          title: 'Media Portfolio',
                          subtitle: 'High-end, editorial photography recommended. 3 images are mandatory (up to 9 total) plus 1 video.',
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
                          child: isDesktop 
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(flex: 2, child: _buildMediaGuide()),
                                  const SizedBox(width: 32),
                                  Expanded(flex: 3, child: _buildMediaUploaders()),
                                ],
                              )
                            : Column(
                                children: [
                                  _buildMediaGuide(),
                                  const SizedBox(height: 32),
                                  _buildMediaUploaders(),
                                ],
                              ),
                        ),

                        const SizedBox(height: 64),
                        const Divider(),
                        const SizedBox(height: 64),

                        // Section 3: Records & Certifications
                        const _SectionHeader(
                          title: 'Records & Certifications',
                          subtitle: 'Detailed pedigree history and health certifications ensure professional standard matchmaking.',
                          step: '03',
                        ),
                        const SizedBox(height: 32),
                        if (isDesktop)
                          Row(
                            children: const [
                              Expanded(child: _DocUploadBox(title: 'Breeding Certificate', subtitle: 'Optional • PDF, JPG, DOC')),
                              SizedBox(width: 24),
                              Expanded(child: _DocUploadBox(title: 'Licence Document', subtitle: 'Optional • PDF, JPG')),
                              SizedBox(width: 24),
                              Expanded(child: _DocUploadBox(title: 'Vaccination Records', subtitle: 'Optional • PDF, JPG')),
                            ],
                          )
                        else
                          Column(
                            children: const [
                              _DocUploadBox(title: 'Breeding Certificate', subtitle: 'Optional • PDF, JPG, DOC'),
                              SizedBox(height: 24),
                              _DocUploadBox(title: 'Licence Document', subtitle: 'Optional • PDF, JPG'),
                              SizedBox(height: 24),
                              _DocUploadBox(title: 'Vaccination Records', subtitle: 'Optional • PDF, JPG'),
                            ],
                          ),

                        const SizedBox(height: 64),
                        const Divider(),
                        const SizedBox(height: 64),

                        // Section 4: Championship Awards
                        const _SectionHeader(
                          title: 'Championship Awards',
                          subtitle: 'Has your pet participated and won in any professional events or championships?',
                          step: '04',
                        ),
                        const SizedBox(height: 24),
                        
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('Add Championship Details', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          subtitle: const Text('Toggle to enter details if your pet has won any awards.'),
                          value: _hasChampionships,
                          activeThumbColor: const Color(0xFF1976D2),
                          onChanged: (val) {
                            setState(() {
                              _hasChampionships = val;
                            });
                          },
                        ),

                        if (_hasChampionships) ...[
                          const SizedBox(height: 32),
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF7F8FA),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Column(
                              children: [
                                if (isDesktop)
                                  Row(
                                    children: const [
                                      Expanded(child: _InputField(label: 'Event Name', placeholder: 'e.g. National Dog Show')),
                                      SizedBox(width: 24),
                                      Expanded(child: _InputField(label: 'Date', placeholder: 'MM/YYYY')),
                                    ],
                                  )
                                else
                                  Column(
                                    children: const [
                                      _InputField(label: 'Event Name', placeholder: 'e.g. National Dog Show'),
                                      SizedBox(height: 24),
                                      _InputField(label: 'Date', placeholder: 'MM/YYYY'),
                                    ],
                                  ),
                                const SizedBox(height: 24),
                                if (isDesktop)
                                  Row(
                                    children: [
                                      Expanded(child: const _InputField(label: 'Location', placeholder: 'City, Country')),
                                      const SizedBox(width: 24),
                                      Expanded(
                                        child: _buildDropdown(
                                          label: 'Place Won',
                                          value: _selectedPlace,
                                          items: _places,
                                          onChanged: (val) => setState(() => _selectedPlace = val),
                                        ),
                                      ),
                                    ],
                                  )
                                else
                                  Column(
                                    children: [
                                      const _InputField(label: 'Location', placeholder: 'City, Country'),
                                      const SizedBox(height: 24),
                                      _buildDropdown(
                                        label: 'Place Won',
                                        value: _selectedPlace,
                                        items: _places,
                                        onChanged: (val) => setState(() => _selectedPlace = val),
                                      ),
                                    ],
                                  ),
                                const SizedBox(height: 32),
                                const _DocUploadBox(title: 'Upload Award/Certificate', subtitle: 'Image or PDF proof of win'),
                              ],
                            ),
                          ),
                        ],

                        const SizedBox(height: 64),
                        
                        // Submit Button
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

  Widget _buildDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.grey.shade800),
        ),
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: value,
              hint: const Text('Please select'),
              items: items.map((item) {
                return DropdownMenuItem(value: item, child: Text(item));
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMediaGuide() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Visual Identity Guide',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        const SizedBox(height: 8),
        Text(
          'Profiles with high-quality, professional photography receive 4x more engagement. Avoid cluttered backgrounds.',
          style: TextStyle(color: Colors.grey.shade600, height: 1.5),
        ),
        const SizedBox(height: 16),
        const _GuideCheck('3 images are absolutely required (up to 9)'),
        const SizedBox(height: 8),
        const _GuideCheck('1 video clip allowed'),
        const SizedBox(height: 8),
        const _GuideCheck('Showcase full body and face clearly'),
      ],
    );
  }

  Widget _buildMediaUploaders() {
    return Column(
      children: [
        InkWell(
          onTap: () {
            setState(() {
              if (_uploadedPhotos < 9) _uploadedPhotos++;
            });
          },
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 140,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: _uploadedPhotos >= 3 ? Colors.green.shade500 : Colors.red.shade200, width: 2), // dashed ideally
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_photo_alternate_outlined, size: 40, color: Colors.blue.shade600),
                  const SizedBox(height: 12),
                  const Text('Click to Upload Photos', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text(
                    '$_uploadedPhotos / 9 Photos Uploaded (${_uploadedPhotos < 3 ? "Need ${3 - _uploadedPhotos} more" : "Requirement met"})',
                    style: TextStyle(
                      color: _uploadedPhotos >= 3 ? Colors.green : Colors.red,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 16),
        InkWell(
          onTap: () => setState(() => _hasVideo = true),
          borderRadius: BorderRadius.circular(12),
          child: Container(
            height: 100,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F8FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200), // dashed ideally
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    _hasVideo ? Icons.check_circle : Icons.videocam_outlined, 
                    size: 32, 
                    color: _hasVideo ? Colors.green : Colors.grey.shade600
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _hasVideo ? '1 Video Selected' : 'Upload 1 Video Clip (Optional)', 
                    style: TextStyle(fontWeight: FontWeight.bold, color: _hasVideo ? Colors.green : Colors.black87)
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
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
            filled: true,
            fillColor: Colors.white,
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
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(16),
      child: Container(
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
              decoration: const BoxDecoration(
                color: Color(0xFFF7F8FA),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.description_outlined, color: Colors.blue.shade600),
            ),
            const SizedBox(height: 16),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16), textAlign: TextAlign.center),
            const SizedBox(height: 4),
            Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 13), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
