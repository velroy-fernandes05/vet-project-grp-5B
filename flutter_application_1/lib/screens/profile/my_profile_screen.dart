import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

import '../../widgets/owner_bottom_navigation.dart';

import '../notification/notification_settings_screen.dart';
import '../support/help_support_screen.dart';
import '../pets/my_pets_screen.dart';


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
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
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

                    // My Pets
                    _settingsCard(
                      title: 'My Pets',
                      subtitle: 'Manage your pet profiles',
                      icon: Icons.pets,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const MyPetsScreen(),
                          ),
                        );
                      },
                    ),

                    // Notifications
                    _settingsCard(
                      title: 'Notifications',
                      subtitle: 'Manage your notification preferences',
                      icon: Icons.notifications_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NotificationSettingsScreen(),
                          ),
                        );
                      },
                    ),

                    // Help & Support
                    _settingsCard(
                      title: 'Help & Support',
                      subtitle: 'Get help with PawCare',
                      icon: Icons.help_outline,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const HelpSupportScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const OwnerBottomNavigation(
        currentIndex: 4,
      ),
    );
  }
}
