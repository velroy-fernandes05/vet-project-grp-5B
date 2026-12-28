import 'package:material_ui/material_ui.dart';

import '../../core/app_colors.dart';
import 'clinic_appointment_store.dart';
import 'appointment_requests_screen.dart';
import 'clinic_appointments_screen.dart';
import 'clinic_hours_screen.dart';
import 'community_alerts_screen.dart';

class ClinicDashboardScreen extends StatelessWidget {
  const ClinicDashboardScreen({super.key});

  Widget _metricCard({
    required BuildContext context,
    required String value,
    required String label,
    required Widget destination,
    bool highlight = false,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(13),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => destination,
            ),
          );
        },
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

  Widget _nextAppointmentCard() {
    final appointment =
        ClinicAppointmentStore.nextAcceptedAppointment;

    if (appointment == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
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
              'No upcoming appointments',
              style: TextStyle(
                color: Color(0xFF26352D),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 5),
            Text(
              'Accepted appointments will appear here.',
              style: TextStyle(
                color: Color(0xFF89948D),
                fontSize: 11,
              ),
            ),
          ],
        ),
      );
    }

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
            '${appointment['pet']} · ${appointment['owner']}',
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '${appointment['time']} · ${appointment['reason']}',
            style: const TextStyle(
              color: Color(0xFF89948D),
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'CONFIRMED',
            style: TextStyle(
              color: Color(0xFF367A5B),
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: ClinicAppointmentStore.revision,
      builder: (context, revision, child) {
        final todayCount =
            ClinicAppointmentStore.todayAppointmentsCount;

        final pendingCount =
            ClinicAppointmentStore.pendingAppointmentsCount;

        return Scaffold(
          backgroundColor: AppColors.background,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(
                      24,
                      12,
                      24,
                      16,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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

                        // Live appointment metrics.
                        Row(
                          children: [
                            _metricCard(
                              context: context,
                              value: todayCount.toString(),
                              label: "Today's appointments",
                              highlight: true,
                              destination:
                                  const ClinicAppointmentsScreen(),
                            ),
                            const SizedBox(width: 10),
                            _metricCard(
                              context: context,
                              value: pendingCount.toString(),
                              label: 'Need your response',
                              destination:
                                  const AppointmentRequestsScreen(),
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        const Text(
                          'NEXT APPOINTMENT',
                          style: TextStyle(
                            color: Color(0xFF26352D),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Live next accepted appointment.
                        _nextAppointmentCard(),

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
      },
    );
  }
}