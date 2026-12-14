
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

class AppointmentRequestsScreen extends StatefulWidget {
  const AppointmentRequestsScreen({super.key});

  @override
  State<AppointmentRequestsScreen> createState() =>
      _AppointmentRequestsScreenState();
}

class _AppointmentRequestsScreenState
    extends State<AppointmentRequestsScreen> {
  String selectedFilter = 'All';

  final List<Map<String, String>> appointments = [
    {
      'pet': 'Milo',
      'owner': 'Alex Morgan',
      'time': 'Today · 10:30 AM',
      'reason': 'General check-up',
      'status': 'Pending',
    },
    {
      'pet': 'Luna',
      'owner': "Sarah D'Souza",
      'time': 'Today · 12:00 PM',
      'reason': 'Vaccination',
      'status': 'Pending',
    },
    {
      'pet': 'Bruno',
      'owner': 'Rohan Naik',
      'time': 'Tomorrow · 09:00 AM',
      'reason': 'Skin concern',
      'status': 'Pending',
    },
  ];

  List<Map<String, String>> get filteredAppointments {
    if (selectedFilter == 'All') {
      return appointments;
    }

    return appointments
        .where((appointment) =>
            appointment['status'] == selectedFilter)
        .toList();
  }

  void updateStatus(
    Map<String, String> appointment,
    String status,
  ) {
    setState(() {
      appointment['status'] = status;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '${appointment['pet']} appointment $status.',
        ),
      ),
    );
  }

  Widget _filterButton(String filter) {
    final selected = selectedFilter == filter;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = filter;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 13,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.button
              : Colors.white,
          border: Border.all(
            color: const Color(0xFFE7EAE5),
          ),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Text(
          filter,
          style: TextStyle(
            color: selected
                ? Colors.white
                : const Color(0xFF24543F),
            fontSize: 9,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _appointmentCard(
    Map<String, String> appointment,
  ) {
    final status = appointment['status']!;

    return Column(
      children: [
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

              Text(
                status.toUpperCase(),
                style: TextStyle(
                  color: status == 'Accepted'
                      ? const Color(0xFF367A5B)
                      : status == 'Declined'
                          ? const Color(0xFFF19A79)
                          : const Color(0xFF367A5B),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        if (status == 'Pending') ...[
          const SizedBox(height: 8),

          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 38,
                  child: OutlinedButton(
                    onPressed: () {
                      updateStatus(
                        appointment,
                        'Declined',
                      );
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor:
                          const Color(0xFFF19A79),
                      side: const BorderSide(
                        color: Color(0xFFE7EAE5),
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(9),
                      ),
                    ),
                    child: const Text(
                      'Decline',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 8),

              Expanded(
                child: SizedBox(
                  height: 38,
                  child: ElevatedButton(
                    onPressed: () {
                      updateStatus(
                        appointment,
                        'Accepted',
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.button,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(9),
                      ),
                    ),
                    child: const Text(
                      'Accept',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ],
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
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    // Header
                    const Text(
                      'APPOINTMENTS',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Appointment requests',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 4),

                    const Text(
                      'Review and manage incoming bookings.',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 13),

                    // Filters
                    Row(
                      children: [
                        _filterButton('All'),
                        const SizedBox(width: 7),
                        _filterButton('Pending'),
                        const SizedBox(width: 7),
                        _filterButton('Accepted'),
                      ],
                    ),

                    const SizedBox(height: 13),

                    // Appointment list
                    ...filteredAppointments.map(
                      (appointment) => Padding(
                        padding: const EdgeInsets.only(
                          bottom: 12,
                        ),
                        child: _appointmentCard(
                          appointment,
                        ),
                      ),
                    ),

                    if (filteredAppointments.isEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(14),
                          border: Border.all(
                            color: const Color(0xFFE7EAE5),
                          ),
                        ),
                        child: const Text(
                          'No appointments in this category.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF89948D),
                            fontSize: 11,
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
