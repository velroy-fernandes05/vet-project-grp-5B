import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/appointment.dart';
import '../../models/clinic.dart';
import '../../services/appointment_service.dart';
import '../../services/clinic_service.dart';
import 'appointment_requests_screen.dart';
import 'clinic_appointments_screen.dart';
import 'clinic_hours_screen.dart';
import 'community_alerts_screen.dart';

class ClinicDashboardScreen extends StatefulWidget {
  final ValueListenable<int>? refreshTick;
  final void Function(int index)? onSelectTab;
  final VoidCallback? onDataChanged;

  const ClinicDashboardScreen({
    super.key,
    this.refreshTick,
    this.onSelectTab,
    this.onDataChanged,
  });

  @override
  State<ClinicDashboardScreen> createState() => _ClinicDashboardScreenState();
}

class _ClinicDashboardScreenState extends State<ClinicDashboardScreen> {
  final _clinicService = ClinicService();
  final _appointmentService = AppointmentService();

  bool _loading = true;
  Clinic? _clinic;
  int _todayCount = 0;
  int _pendingCount = 0;
  Appointment? _nextConfirmed;

  @override
  void initState() {
    super.initState();
    widget.refreshTick?.addListener(_loadDashboard);
    _loadDashboard();
  }

  @override
  void dispose() {
    widget.refreshTick?.removeListener(_loadDashboard);
    super.dispose();
  }

  Future<void> _loadDashboard() async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final clinic = await _clinicService.getMyClinic();
      List<Appointment> appts = [];
      if (clinic != null) {
        appts = await _appointmentService.getClinicAppointments(clinic.id);
      }

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);

      final todayAppts = appts.where((a) {
        final d = a.appointmentDate;
        return d.year == today.year &&
            d.month == today.month &&
            d.day == today.day &&
            a.status != 'Declined' &&
            a.status != 'Cancelled' &&
            a.status != 'Completed';
      }).length;

      final pending = appts.where((a) => a.status == 'Pending').length;
      final upcomingAccepted = appts.where((a) {
        final d = DateTime(
          a.appointmentDate.year,
          a.appointmentDate.month,
          a.appointmentDate.day,
        );
        return a.status == 'Accepted' && !d.isBefore(today);
      }).toList();

      if (!mounted) return;
      setState(() {
        _clinic = clinic;
        _todayCount = todayAppts;
        _pendingCount = pending;
        _nextConfirmed =
            upcomingAccepted.isNotEmpty ? upcomingAccepted.first : null;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _metricCard({
    required String value,
    required String label,
    required VoidCallback onTap,
    bool highlight = false,
  }) {
    return Expanded(
      child: InkWell(
        borderRadius: BorderRadius.circular(13),
        onTap: onTap,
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
                style: const TextStyle(color: Color(0xFF89948D), fontSize: 9),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _sectionCard(String title, String subtitle, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: Container(
        width: double.infinity,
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
            const Icon(Icons.chevron_right, color: Color(0xFF89948D)),
          ],
        ),
      ),
    );
  }

  Widget _nextAppointmentCard() {
    final appointment = _nextConfirmed;
    if (appointment == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: const Color(0xFFE7EAE5)),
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
              style: TextStyle(color: Color(0xFF89948D), fontSize: 11),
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
        border: Border.all(color: const Color(0xFFE7EAE5)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${appointment.petName ?? 'Pet'} · ${appointment.ownerName ?? 'Owner'}',
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            '${appointment.formattedDate} · ${appointment.formattedTime} · ${appointment.reason}',
            style: const TextStyle(color: Color(0xFF89948D), fontSize: 11),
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
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: _loadDashboard,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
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
                Text(
                  _clinic?.name ?? 'Your Veterinary Clinic',
                  style: const TextStyle(
                    color: Color(0xFF89948D),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 17),

                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                  )
                else ...[
                  Row(
                    children: [
                      _metricCard(
                        value: '$_todayCount',
                        label: "Today's appointments",
                        highlight: true,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const ClinicAppointmentsScreen(),
                            ),
                          );
                          widget.onDataChanged?.call();
                        },
                      ),
                      const SizedBox(width: 10),
                      _metricCard(
                        value: '$_pendingCount',
                        label: 'Need your response',
                        onTap: () {
                          if (widget.onSelectTab != null) {
                            widget.onSelectTab!(1);
                          } else {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const AppointmentRequestsScreen(),
                              ),
                            );
                          }
                        },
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
                  _nextAppointmentCard(),
                ],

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
                  'Appointment requests',
                  'Review and respond to bookings',
                  () {
                    if (widget.onSelectTab != null) {
                      widget.onSelectTab!(1);
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AppointmentRequestsScreen(),
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 9),

                _sectionCard(
                  'Clinic hours',
                  'Set weekly availability',
                  () {
                    if (widget.onSelectTab != null) {
                      widget.onSelectTab!(3);
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ClinicHoursScreen(),
                        ),
                      );
                    }
                  },
                ),
                const SizedBox(height: 9),

                _sectionCard(
                  'Community alerts',
                  'Lost and found reports nearby',
                  () {
                    if (widget.onSelectTab != null) {
                      widget.onSelectTab!(4);
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CommunityAlertsScreen(),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
