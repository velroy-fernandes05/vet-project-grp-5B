
import 'package:flutter_application_1/widgets/owner_bottom_navigation.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

import '../home/home_dashboard_screen.dart';
import '../pets/pet_profile_screen.dart';
import '../appointments/book_appointment_screen.dart';
import '../explore/care_near_you_screen.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() =>
      _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  final nameController =
      TextEditingController(text: 'Alex Morgan');

  final emailController =
      TextEditingController(text: 'alex.morgan@email.com');

  final phoneController =
      TextEditingController(text: '+91 98765 43210');

  final locationController =
      TextEditingController(text: 'Margao, Goa');

  bool isEditing = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    locationController.dispose();
    super.dispose();
  }

  void _onNavigationTap(int index) {
    Widget? screen;

    switch (index) {
      case 0:
        screen = const HomeDashboardScreen();
        break;
      case 1:
        screen = const PetProfileScreen();
        break;
      case 2:
        screen = const BookAppointmentScreen();
        break;
      case 3:
        screen = const CareNearYouScreen();
        break;
      case 4:
        return;
    }

    if (screen != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => screen!),
      );
    }
  }

  Widget _profileField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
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
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: const Color(0xFFE7EAE5),
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: controller,
            readOnly: !isEditing,
            keyboardType: keyboardType,
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 12,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 11,
                vertical: 11,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _settingsCard({
    required String title,
    required String subtitle,
    required IconData icon,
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
      child: Row(
        children: [
          Expanded(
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
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF89948D),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Icon(
            icon,
            size: 18,
            color: const Color(0xFF89948D),
          ),
        ],
      ),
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
                    const Text(
                      'ACCOUNT',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'My profile',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Manage your personal information.',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Container(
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
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            nameController.text,
                            style: const TextStyle(
                              color: Color(0xFF26352D),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          const SizedBox(height: 5),

                          const Text(
                            'Pet owner',
                            style: TextStyle(
                              color: Color(0xFF89948D),
                              fontSize: 11,
                            ),
                          ),

                          const SizedBox(height: 5),

                          GestureDetector(
                            onTap: () {
                              setState(() {
                                isEditing = !isEditing;
                              });
                            },
                            child: Text(
                              isEditing ? 'DONE' : 'EDIT PROFILE',
                              style: const TextStyle(
                                color: Color(0xFF367A5B),
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    _profileField(
                      label: 'EMAIL ADDRESS',
                      controller: emailController,
                      keyboardType:
                          TextInputType.emailAddress,
                    ),

                    const SizedBox(height: 12),

                    _profileField(
                      label: 'PHONE NUMBER',
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                    ),

                    const SizedBox(height: 12),

                    _profileField(
                      label: 'LOCATION',
                      controller: locationController,
                    ),

                    const SizedBox(height: 14),

                    _settingsCard(
                      title: 'My pets',
                      subtitle: 'Manage Milo and other pets',
                      icon: Icons.chevron_right,
                    ),

                    const SizedBox(height: 9),

                    _settingsCard(
                      title: 'Notifications',
                      subtitle:
                          'Appointment and care reminders',
                      icon: Icons.chevron_right,
                    ),

                    const SizedBox(height: 9),

                    _settingsCard(
                      title: 'Help & support',
                      subtitle: 'Get assistance',
                      icon: Icons.chevron_right,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: OwnerBottomNavigation(
        currentIndex: 4,
        onTap: _onNavigationTap,
      ),
    );
  }
}
