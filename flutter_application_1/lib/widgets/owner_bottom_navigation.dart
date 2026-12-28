import 'package:material_ui/material_ui.dart';
import '../core/app_colors.dart';

import '../screens/home/home_dashboard_screen.dart';
import '../screens/appointments/my_appointments_screen.dart';
import '../screens/explore/care_near_you_screen.dart';
import '../screens/profile/my_profile_screen.dart';
import '../screens/pets/my_pets_screen.dart';

class OwnerBottomNavigation extends StatelessWidget {
  final int currentIndex;

  const OwnerBottomNavigation({
    super.key,
    required this.currentIndex,
  });

  void _navigate(BuildContext context, int index) {
    if (index == currentIndex) return;

    final screens = <Widget>[
      const HomeDashboardScreen(),
      const MyPetsScreen(),
      const MyAppointmentsScreen(),
      const CareNearYouScreen(),
      const MyProfileScreen(),
    ];

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => screens[index],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final icons = [
      Icons.home_outlined,
      Icons.pets_outlined,
      Icons.calendar_month_outlined,
      Icons.explore_outlined,
      Icons.person_outline,
    ];

    final activeIcons = [
      Icons.home,
      Icons.pets,
      Icons.calendar_month,
      Icons.explore,
      Icons.person,
    ];

    final labels = [
      'Home',
      'Pets',
      'Book',
      'Explore',
      'Profile',
    ];

    return SafeArea(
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
            final selected = currentIndex == index;

            final color = selected
                ? const Color(0xFF367A5B)
                : AppColors.secondaryText;

            return Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(10),
                onTap: () => _navigate(context, index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        selected
                            ? activeIcons[index]
                            : icons[index],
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
    );
  }
}