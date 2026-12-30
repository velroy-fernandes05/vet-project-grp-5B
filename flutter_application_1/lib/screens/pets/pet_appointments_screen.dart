import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/appointment.dart';
import '../../models/pet.dart';
import '../../services/appointment_service.dart';

class PetAppointmentsScreen extends StatefulWidget {
  final Pet pet;

  const PetAppointmentsScreen({super.key, required this.pet});

  @override
  State<PetAppointmentsScreen> createState() => _PetAppointmentsScreenState();
}

class _PetAppointmentsScreenState extends State<PetAppointmentsScreen> {
  final _appointmentService = AppointmentService();
  bool _loading = true;
  List<Appointment> _appointments = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final all = await _appointmentService.getOwnerAppointments();
      if (!mounted) return;
      setState(() {
        _appointments = all.where((a) => a.petId == widget.pet.id).toList();
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Widget _sectionTitle(String title, int count) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color(0xFF26352D),
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F0E9),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count',
            style: const TextStyle(
              color: Color(0xFF367A5B),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }

  Widget _appointmentCard(Appointment appt, bool upcoming) {
    final statusColor =
        upcoming ? const Color(0xFF367A5B) : const Color(0xFF89948D);

    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE7EAE5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F0E9),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.local_hospital_outlined,
                  color: Color(0xFF367A5B),
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      appt.clinicName ?? 'Veterinary Clinic',
                      style: const TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      appt.reason,
                      style: const TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  appt.status,
                  style: TextStyle(
                    color: statusColor,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Color(0xFFE7EAE5)),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 15,
                color: Color(0xFF89948D),
              ),
              const SizedBox(width: 7),
              Text(
                appt.formattedDate,
                style: const TextStyle(color: Color(0xFF26352D), fontSize: 12),
              ),
              const SizedBox(width: 18),
              const Icon(Icons.access_time, size: 15, color: Color(0xFF89948D)),
              const SizedBox(width: 7),
              Text(
                appt.formattedTime,
                style: const TextStyle(color: Color(0xFF26352D), fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _emptyMessage(String message) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE7EAE5)),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.event_busy_outlined,
            size: 30,
            color: Color(0xFF89948D),
          ),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: const TextStyle(color: Color(0xFF89948D), fontSize: 12),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final upcoming = _appointments
        .where((a) => a.status == 'Pending' || a.status == 'Accepted')
        .toList();
    final past = _appointments
        .where((a) =>
            a.status == 'Completed' ||
            a.status == 'Declined' ||
            a.status == 'Cancelled')
        .toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF26352D)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Appointments',
          style: TextStyle(
            color: Color(0xFF26352D),
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        centerTitle: false,
      ),
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : RefreshIndicator(
                color: AppColors.primary,
                onRefresh: _load,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${widget.pet.name}'s appointments",
                        style: const TextStyle(
                          color: Color(0xFF26352D),
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'View upcoming and previous veterinary visits.',
                        style: TextStyle(
                          color: Color(0xFF89948D),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 28),

                      _sectionTitle('Upcoming appointments', upcoming.length),
                      if (upcoming.isEmpty)
                        _emptyMessage('No upcoming appointments.')
                      else
                        ...upcoming.map((a) => _appointmentCard(a, true)),

                      const SizedBox(height: 28),
                      _sectionTitle('Past appointments', past.length),
                      if (past.isEmpty)
                        _emptyMessage('No past appointments.')
                      else
                        ...past.map((a) => _appointmentCard(a, false)),
                    ],
                  ),
                ),
              ),
      ),
    );
  }
}
