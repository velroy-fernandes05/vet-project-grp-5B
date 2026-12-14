
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import 'appointment_requests_screen.dart';
import 'business_profile_screen.dart';
import 'clinic_hours_screen.dart';
import 'community_alerts_screen.dart';

class ClinicDashboardScreen extends StatelessWidget {
  const ClinicDashboardScreen({super.key});

  Widget _metricCard({
    required String value,
    required String label,
    bool highlight = false,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              value,
              style: TextStyle(
                color: highlight
                    ? const Color(0xFF367A5B)
                    : const Color(0xFF26352D),
                fontSize: 24,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              label,
              style: const TextStyle(
                color: Color(0xFF89948D),
                fontSize: 9,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard(
    BuildContext context,
    String title,
    String subtitle,
    Widget destination,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => destination,
          ),
        );
      },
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
            const Icon(
              Icons.chevron_right,
              color: Color(0xFF89948D),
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
                    // Greeting
                    const Text(
                      'Good morning',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 3),

                    const Text(
                      'Greenwood Animal Clinic',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 17),

                    // Appointment metrics
                    Row(
                      children: [
                        _metricCard(
                          value: '8',
                          label: "Today's appointments",
                          highlight: true,
                        ),
                        const SizedBox(width: 10),
                        _metricCard(
                          value: '3',
                          label: 'Need your response',
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Next appointment
                    const Text(
                      'NEXT APPOINTMENT',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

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
                            'Milo · Alex Morgan',
                            style: TextStyle(
                              color: Color(0xFF26352D),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            '10:30 AM · General check-up',
                            style: TextStyle(
                              color: Color(0xFF89948D),
                              fontSize: 11,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'CONFIRMED',
                            style: TextStyle(
                              color: Color(0xFF367A5B),
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 18),

                    const Text(
                      'MANAGE YOUR CLINIC',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    _sectionCard(
                      context,
                      'Appointment requests',
                      'Review and respond to bookings',
                      const AppointmentRequestsScreen(),
                    ),

                    const SizedBox(height: 9),

                    _sectionCard(
                      context,
                      'Business profile',
                      'Clinic information and photos',
                      const BusinessProfileScreen(),
                    ),

                    const SizedBox(height: 9),

                    _sectionCard(
                      context,
                      'Clinic hours',
                      'Set weekly availability',
                      const ClinicHoursScreen(),
                    ),

                    const SizedBox(height: 9),

                    _sectionCard(
                      context,
                      'Community alerts',
                      'Lost and found reports nearby',
                      const CommunityAlertsScreen(),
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
