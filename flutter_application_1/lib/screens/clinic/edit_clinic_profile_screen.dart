
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

class BusinessProfileScreen extends StatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  State<BusinessProfileScreen> createState() =>
      _BusinessProfileScreenState();
}

class _BusinessProfileScreenState
    extends State<BusinessProfileScreen> {
  final businessNameController = TextEditingController(
    text: 'Greenwood Animal Clinic',
  );

  final phoneController = TextEditingController(
    text: '+91 832 271 4567',
  );

  final emailController = TextEditingController(
    text: 'hello@greenwoodclinic.in',
  );

  final addressController = TextEditingController(
    text: 'Margao, Goa',
  );

  final aboutController = TextEditingController(
    text: 'Compassionate veterinary care',
  );

  @override
  void dispose() {
    businessNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    addressController.dispose();
    aboutController.dispose();
    super.dispose();
  }

  Widget _profileField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF89948D),
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: const TextStyle(
            color: Color(0xFF26352D),
            fontSize: 12,
          ),
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(11),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFE7EAE5),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFFE7EAE5),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: Color(0xFF367A5B),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  24, 12, 24, 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header
                    const Text(
                      'CLINIC SETTINGS',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Business profile',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Keep your clinic information up to date.',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 15),

                    // Photo upload
                    GestureDetector(
                      onTap: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Photo upload will be implemented later.',
                            ),
                          ),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE4F0E7),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '＋',
                              style: TextStyle(
                                color: Color(0xFF367A5B),
                                fontSize: 22,
                              ),
                            ),
                            SizedBox(height: 7),
                            Text(
                              'Add clinic photos',
                              style: TextStyle(
                                color: Color(0xFF24543F),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Business name
                    _profileField(
                      label: 'BUSINESS NAME',
                      controller: businessNameController,
                    ),

                    const SizedBox(height: 10),

                    // Phone
                    _profileField(
                      label: 'PHONE NUMBER',
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                    ),

                    const SizedBox(height: 10),

                    // Email
                    _profileField(
                      label: 'EMAIL ADDRESS',
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 10),

                    // Address
                    _profileField(
                      label: 'ADDRESS',
                      controller: addressController,
                    ),

                    const SizedBox(height: 10),

                    // About clinic
                    _profileField(
                      label: 'ABOUT YOUR CLINIC',
                      controller: aboutController,
                      maxLines: 2,
                    ),

                    const SizedBox(height: 14),

                    // Save button
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          if (businessNameController.text.trim().isEmpty ||
                              phoneController.text.trim().isEmpty ||
                              emailController.text.trim().isEmpty ||
                              addressController.text.trim().isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please fill in all required fields.'),
                              ),
                            );
                            return;
                          }

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Clinic profile saved successfully!'),
                            ),
                          );

                          Navigator.pop(context);
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF367A5B),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Save clinic profile',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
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
