import 'package:material_ui/material_ui.dart';

import '../../core/app_colors.dart';

import 'clinic_dashboard_screen.dart';
import 'appointment_requests_screen.dart';
import 'clinic_profile_screen.dart';
import 'clinic_hours_screen.dart';
import 'community_alerts_screen.dart';

class ClinicNavigationScreen extends StatefulWidget {
  const ClinicNavigationScreen({super.key});

  @override
  State<ClinicNavigationScreen> createState() =>
      _ClinicNavigationScreenState();
}

class _ClinicNavigationScreenState
    extends State<ClinicNavigationScreen> {
  int selectedIndex = 0;

  final List<Widget> screens = const [
    ClinicDashboardScreen(),
    AppointmentRequestsScreen(),
    ClinicProfileScreen(),
    ClinicHoursScreen(),
    CommunityAlertsScreen(),
  ];

  final List<IconData> icons = [
    Icons.home_outlined,
    Icons.receipt_long_outlined,
    Icons.person_outline,
    Icons.access_time,
    Icons.favorite_border,
  ];

  final List<String> labels = [
    'Home',
    'Requests',
    'Profile',
    'Hours',
    'Alerts',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF8F2),
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: screens,
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          margin: const EdgeInsets.fromLTRB(24, 0, 24, 8),
          padding: const EdgeInsets.symmetric(
            horizontal: 5,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: const Color(0xFFE7EAE5),
            ),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(5, (index) {
              final selected = selectedIndex == index;
              final color = selected
                  ? const Color(0xFF367A5B)
                  : AppColors.secondaryText;

              return Expanded(
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  onTap: () {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 4,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          icons[index],
                          size: 19,
                          color: color,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          labels[index],
                          style: TextStyle(
                            color: color,
                            fontSize: 9,
                            fontWeight: selected
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
