
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../widgets/owner_bottom_navigation.dart';

import '../home/home_dashboard_screen.dart';
import '../appointments/book_appointment_screen.dart';
import '../explore/care_near_you_screen.dart';
import '../profile/my_profile_screen.dart';

class PetProfileScreen extends StatelessWidget {
  const PetProfileScreen({super.key});

  Widget _detailField(String label, String value) {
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
          width: double.infinity,
          padding: const EdgeInsets.symmetric(
            horizontal: 11,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: const Color(0xFFE7EAE5),
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _recordCard(BuildContext context, String title, String subtitle) {
    return InkWell(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('$title details coming soon.')),
        );
      },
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
    );
  }

  void _navigate(BuildContext context, int index) {
    Widget? screen;

    switch (index) {
      case 0:
        screen = const HomeDashboardScreen();
        break;
      case 1:
        return;
      case 2:
        screen = const BookAppointmentScreen();
        break;
      case 3:
        screen = const CareNearYouScreen();
        break;
      case 4:
        screen = const MyProfileScreen();
        break;
    }

    if (screen != null) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => screen!),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'MY PETS',
                style: TextStyle(
                  color: Color(0xFF367A5B),
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),

              const Text(
                "Milo's profile",
                style: TextStyle(
                  color: Color(0xFF26352D),
                  fontSize: 23,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),

              const Text(
                "Your pet's details and health history.",
                style: TextStyle(
                  color: Color(0xFF89948D),
                  fontSize: 11,
                ),
              ),

              const SizedBox(height: 18),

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
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Milo',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Golden Retriever · 2 years old',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'HEALTHY',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              _detailField('BREED', 'Golden Retriever'),
              const SizedBox(height: 12),
              _detailField('DATE OF BIRTH', '14 March 2024'),
              const SizedBox(height: 12),
              _detailField('WEIGHT', '28 kg'),

              const SizedBox(height: 18),

              const Text(
                'HEALTH & RECORDS',
                style: TextStyle(
                  color: Color(0xFF26352D),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 12),

              _recordCard(
                context,
                'Vaccinations',
                'Next vaccine due in 12 days',
              ),
              const SizedBox(height: 10),

              _recordCard(
                context,
                'Appointments',
                '2 upcoming · 4 completed',
              ),
              const SizedBox(height: 10),

              _recordCard(
                context,
                'Medical records',
                '3 documents saved',
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: OwnerBottomNavigation(
        currentIndex: 1,
        onTap: (index) => _navigate(context, index),
      ),
    );
  }
}
