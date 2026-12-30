import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/clinic.dart';
import '../../services/clinic_service.dart';

class ClinicHoursScreen extends StatefulWidget {
  final ValueListenable<int>? refreshTick;
  final VoidCallback? onDataChanged;

  const ClinicHoursScreen({
    super.key,
    this.refreshTick,
    this.onDataChanged,
  });

  @override
  State<ClinicHoursScreen> createState() => _ClinicHoursScreenState();
}

class _ClinicHoursScreenState extends State<ClinicHoursScreen> {
  final _clinicService = ClinicService();
  final List<String> days = ClinicService.weekDays;

  final Map<String, TimeOfDay> openingTimes = {};
  final Map<String, TimeOfDay> closingTimes = {};
  final Map<String, bool> isOpen = {};

  bool _loading = true;
  bool _saving = false;
  String? _clinicId;

  @override
  void initState() {
    super.initState();
    for (final day in days) {
      openingTimes[day] = const TimeOfDay(hour: 9, minute: 0);
      closingTimes[day] = const TimeOfDay(hour: 18, minute: 0);
      isOpen[day] = day != 'Sunday';
    }
    widget.refreshTick?.addListener(_loadHours);
    _loadHours();
  }

  @override
  void dispose() {
    widget.refreshTick?.removeListener(_loadHours);
    super.dispose();
  }

  Future<void> _loadHours() async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final clinic = await _clinicService.getMyClinic();
      if (clinic != null) {
        _clinicId = clinic.id;
        final rows = await _clinicService.getClinicHours(clinic.id);
        for (final h in rows) {
          openingTimes[h.dayOfWeek] = h.openTime;
          closingTimes[h.dayOfWeek] = h.closeTime;
          isOpen[h.dayOfWeek] = h.isOpen;
        }
      }
      if (mounted) setState(() => _loading = false);
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  String formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0 ? 12 : time.hourOfPeriod;
    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';
    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  Future<void> selectTime(String day, bool isOpening) async {
    final currentTime = isOpening ? openingTimes[day]! : closingTimes[day]!;
    final selected = await showTimePicker(
      context: context,
      initialTime: currentTime,
    );

    if (selected != null) {
      setState(() {
        if (isOpening) {
          openingTimes[day] = selected;
        } else {
          closingTimes[day] = selected;
        }
      });
    }
  }

  Widget _dayCard(String day) {
    final open = isOpen[day] ?? false;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE7EAE5)),
        borderRadius: BorderRadius.circular(11),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            day,
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 7),
          Row(
            children: [
              if (open) ...[
                GestureDetector(
                  onTap: () => selectTime(day, true),
                  child: Text(
                    formatTime(openingTimes[day]!),
                    style: const TextStyle(
                      color: Color(0xFF26352D),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const Text(
                  '  –  ',
                  style: TextStyle(color: Color(0xFF26352D), fontSize: 11),
                ),
                GestureDetector(
                  onTap: () => selectTime(day, false),
                  child: Text(
                    formatTime(closingTimes[day]!),
                    style: const TextStyle(
                      color: Color(0xFF26352D),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ] else
                const Text(
                  'Closed',
                  style: TextStyle(color: Color(0xFF26352D), fontSize: 11),
                ),
              const Spacer(),
              Text(
                open ? 'OPEN' : 'CLOSED',
                style: TextStyle(
                  color: open
                      ? const Color(0xFF367A5B)
                      : const Color(0xFF89948D),
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 5),
              Switch(
                value: open,
                activeThumbColor: const Color(0xFF367A5B),
                onChanged: (value) => setState(() => isOpen[day] = value),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> publishHours() async {
    if (_clinicId == null) return;
    setState(() => _saving = true);
    try {
      final list = days
          .map(
            (day) => ClinicHour(
              clinicId: _clinicId!,
              dayOfWeek: day,
              isOpen: isOpen[day] ?? false,
              openTime: openingTimes[day]!,
              closeTime: closingTimes[day]!,
            ),
          )
          .toList();
      await _clinicService.saveClinicHours(_clinicId!, list);
      widget.onDataChanged?.call();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Clinic hours published successfully!')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save clinic hours.')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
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
                      'CLINIC SETTINGS',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Clinic hours',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Set the hours pet owners can book.',
                      style: TextStyle(color: Color(0xFF89948D), fontSize: 11),
                    ),
                    const SizedBox(height: 12),
                    ...days.map(_dayCard),
                    const SizedBox(height: 5),
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: _saving ? null : publishHours,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF367A5B),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          _saving ? 'Publishing...' : 'Publish hours',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
