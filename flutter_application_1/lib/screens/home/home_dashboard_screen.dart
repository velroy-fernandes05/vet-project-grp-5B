
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

import '../../widgets/owner_bottom_navigation.dart';

import '../pets/pet_profile_screen.dart';
import '../appointments/book_appointment_screen.dart';
import '../appointments/appointment_confirmation_screen.dart';
import '../explore/care_near_you_screen.dart';
import '../community/lost_found_report_screen.dart';
import '../profile/my_profile_screen.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() =>
      _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  int _selectedIndex = 0;

  void _openScreen(Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: Color(0xFF26352D),
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required String subtitle,
    String? footer,
    VoidCallback? onTap,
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF26352D),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF89948D),
              ),
            ),
            if (footer != null) ...[
              const SizedBox(height: 7),
              Text(
                footer,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF367A5B),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _onNavigationTap(int index) {
    setState(() {
      _selectedIndex = index;
    });

    switch (index) {
      case 0:
        // Already on Home
        break;
      case 1:
        _openScreen(const PetProfileScreen());
        break;
      case 2:
        _openScreen(const BookAppointmentScreen());
        break;
      case 3:
        _openScreen(const CareNearYouScreen());
        break;
      case 4:
        _openScreen(const MyProfileScreen());
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Good morning, Alex 👋',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF26352D),
                ),
              ),

              const SizedBox(height: 3),

              const Text(
                "Here's what's happening with your pets today.",
                style: TextStyle(
                  fontSize: 11,
                  color: Color(0xFF89948D),
                ),
              ),

              const SizedBox(height: 18),

              _infoCard(
                title: 'Milo · Golden Retriever',
                subtitle: '2 years old · Your pet is looking healthy',
                footer: 'NEXT VACCINE · DUE IN 12 DAYS',
                onTap: () => _openScreen(const PetProfileScreen()),
              ),

              const SizedBox(height: 20),

              _sectionTitle('QUICK ACTIONS'),

              const SizedBox(height: 10),

              _infoCard(
                title: 'Book a vet',
                subtitle: 'Choose a clinic and time',
                onTap: () => _openScreen(const BookAppointmentScreen()),
              ),

              const SizedBox(height: 9),

              _infoCard(
                title: 'Care near you',
                subtitle: 'Find nearby pet services',
                onTap: () => _openScreen(const CareNearYouScreen()),
              ),

              const SizedBox(height: 9),

              _infoCard(
                title: 'Lost or found',
                subtitle: 'Create a community report',
                onTap: () => _openScreen(const LostFoundReportScreen()),
              ),

              const SizedBox(height: 18),

              _infoCard(
                title: 'Upcoming appointment',
                subtitle: 'Greenwood Animal Clinic · Friday, 10:30 AM',
                footer: 'CONFIRMED',
                onTap: () => _openScreen(
                  const AppointmentConfirmationScreen(
                    selectedDate: 'Wed 14',
                    selectedTime: '10:30 AM',
                    reason: 'General check-up',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: OwnerBottomNavigation(
        currentIndex: _selectedIndex,
        onTap: _onNavigationTap,
      ),
    );
  }
}
