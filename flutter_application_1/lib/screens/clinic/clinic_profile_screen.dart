
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

import 'edit_clinic_profile_screen.dart';

class ClinicProfileScreen extends StatelessWidget {
  const ClinicProfileScreen({super.key});

  Widget _infoCard({
    required String title,
    required Widget content,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFFE7EAE5),
        ),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          content,
        ],
      ),
    );
  }

  Widget _description(String value) {
    return Text(
      value,
      style: const TextStyle(
        color: Color(0xFF89948D),
        fontSize: 11,
      ),
    );
  }

 

  void _showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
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
                      'PUBLIC LISTING',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Clinic profile',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    _description(
                      'Preview how pet owners see your clinic.',
                    ),

                    const SizedBox(height: 12),

                    // Clinic cover
                    Container(
                      width: double.infinity,
                      height: 110,
                      padding: const EdgeInsets.all(16),
                      alignment: Alignment.topLeft,
                      decoration: BoxDecoration(
                        color: const Color(0xFF24543F),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Text(
                        'GREENWOOD ANIMAL CLINIC',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(height: 9),

                    // Clinic information
                    _infoCard(
                      title: 'Greenwood Animal Clinic',
                      content: const Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Veterinary care · Margao, Goa',
                            style: TextStyle(
                              color: Color(0xFF89948D),
                              fontSize: 11,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'OPEN TODAY',
                            style: TextStyle(
                              color: Color(0xFF367A5B),
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 9),

                    // About
                    _infoCard(
                      title: 'About',
                      content: _description(
                        'Compassionate veterinary care for pets in the community.',
                      ),
                    ),

                    const SizedBox(height: 9),

                    // Contact
                    _infoCard(
                      title: 'Contact',
                      content: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          _description(
                            'Phone · +91 832 271 4567',
                          ),
                          const SizedBox(height: 4),
                          _description(
                            'Email · hello@greenwoodclinic.in',
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 9),

                    // Location
                    _infoCard(
                      title: 'Location',
                      content: Row(
                        children: [
                          Expanded(
                            child: _description(
                              'Margao, Goa',
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              _showMessage(
                                context,
                                'Map integration will be added later.',
                              );
                            },
                            child: const Text(
                              'View on map',
                              style: TextStyle(
                                color: Color(0xFF367A5B),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 9),

                    // Opening hours
                    _infoCard(
                      title: 'Opening hours',
                      content: _description(
                        'Mon–Sat · 09:00 AM – 06:00 PM',
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Edit profile button
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const BusinessProfileScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF367A5B),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Edit Clinic profile',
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
