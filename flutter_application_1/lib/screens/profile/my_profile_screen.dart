import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../services/auth_service.dart';
import '../../widgets/owner_bottom_navigation.dart';
import '../auth/sign_in_screen.dart';
import '../notification/notification_settings_screen.dart';
import '../pets/my_pets_screen.dart';
import '../support/help_support_screen.dart';

class MyProfileScreen extends StatefulWidget {
  const MyProfileScreen({super.key});

  @override
  State<MyProfileScreen> createState() => _MyProfileScreenState();
}

class _MyProfileScreenState extends State<MyProfileScreen> {
  final _authService = AuthService();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final locationController = TextEditingController();

  bool _loading = true;
  bool isEditing = false;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    locationController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    setState(() => _loading = true);
    try {
      final profile = await _authService.getCurrentProfile();
      if (!mounted) return;
      if (profile != null) {
        nameController.text = profile.fullName;
        emailController.text = profile.email;
        phoneController.text = profile.phone ?? '';
        locationController.text = profile.location ?? '';
      }
      setState(() => _loading = false);
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _toggleEditOrSave() async {
    if (!isEditing) {
      setState(() => isEditing = true);
      return;
    }

    try {
      await _authService.updateProfile(
        fullName: nameController.text,
        phone: phoneController.text,
        location: locationController.text,
      );
      if (!mounted) return;
      setState(() => isEditing = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile saved!')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update profile.')),
      );
    }
  }

  Future<void> _signOut() async {
    await _authService.signOut();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const SignInScreen()),
      (route) => false,
    );
  }

  Widget _profileField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    bool editable = true,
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
            border: Border.all(color: const Color(0xFFE7EAE5)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: TextField(
            controller: controller,
            readOnly: !isEditing || !editable,
            keyboardType: keyboardType,
            style: const TextStyle(color: Color(0xFF26352D), fontSize: 12),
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
        margin: const EdgeInsets.only(bottom: 9),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFE7EAE5)),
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
            Icon(icon, size: 18, color: const Color(0xFF89948D)),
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
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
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
                      style: TextStyle(color: Color(0xFF89948D), fontSize: 11),
                    ),
                    const SizedBox(height: 15),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        border: Border.all(color: const Color(0xFFE7EAE5)),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            nameController.text.isEmpty
                                ? 'Pet Owner'
                                : nameController.text,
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
                            onTap: _toggleEditOrSave,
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

                    if (isEditing) ...[
                      _profileField(
                        label: 'FULL NAME',
                        controller: nameController,
                      ),
                      const SizedBox(height: 12),
                    ],

                    _profileField(
                      label: 'EMAIL ADDRESS',
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                      editable: false,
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
                    _settingsCard(
                      title: 'Notifications',
                      subtitle: 'Manage your notification preferences',
                      icon: Icons.notifications_outlined,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const NotificationSettingsScreen(),
                          ),
                        );
                      },
                    ),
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
                    _settingsCard(
                      title: 'Sign Out',
                      subtitle: 'Log out of your PawCare account',
                      icon: Icons.logout,
                      onTap: _signOut,
                    ),
                  ],
                ),
              ),
      ),
      bottomNavigationBar: const OwnerBottomNavigation(currentIndex: 4),
    );
  }
}
