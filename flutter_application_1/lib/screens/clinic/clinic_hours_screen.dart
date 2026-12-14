
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

class ClinicHoursScreen extends StatefulWidget {
  const ClinicHoursScreen({super.key});

  @override
  State<ClinicHoursScreen> createState() =>
      _ClinicHoursScreenState();
}

class _ClinicHoursScreenState extends State<ClinicHoursScreen> {
  final List<String> days = [
    'Monday',
    'Tuesday',
    'Wednesday',
    'Thursday',
    'Friday',
    'Saturday',
    'Sunday',
  ];

  final Map<String, TimeOfDay?> openingTimes = {};
  final Map<String, TimeOfDay?> closingTimes = {};
  final Map<String, bool> isOpen = {};

  @override
  void initState() {
    super.initState();

    for (final day in days) {
      openingTimes[day] = const TimeOfDay(
        hour: 9,
        minute: 0,
      );

      closingTimes[day] = const TimeOfDay(
        hour: 18,
        minute: 0,
      );

      isOpen[day] = day != 'Sunday';
    }
  }

  String formatTime(TimeOfDay time) {
    final hour = time.hourOfPeriod == 0
        ? 12
        : time.hourOfPeriod;

    final minute = time.minute.toString().padLeft(2, '0');
    final period = time.period == DayPeriod.am ? 'AM' : 'PM';

    return '${hour.toString().padLeft(2, '0')}:$minute $period';
  }

  Future<void> selectTime(
    String day,
    bool isOpening,
  ) async {
    final currentTime = isOpening
        ? openingTimes[day]!
        : closingTimes[day]!;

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
        border: Border.all(
          color: const Color(0xFFE7EAE5),
        ),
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
                    formatTime(openingTimes[day]!) ,
                    style: const TextStyle(
                      color: Color(0xFF26352D),
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                const Text(
                  '  –  ',
                  style: TextStyle(
                    color: Color(0xFF26352D),
                    fontSize: 11,
                  ),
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
                  style: TextStyle(
                    color: Color(0xFF26352D),
                    fontSize: 11,
                  ),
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
                onChanged: (value) {
                  setState(() {
                    isOpen[day] = value;
                  });
                },
              ),
            ],
          ),
        ],
      ),
    );
  }

  void publishHours() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Clinic hours published successfully!'),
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
                    // Header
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
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Weekly hours
                    ...days.map(_dayCard),

                    const SizedBox(height: 5),

                    // Publish button
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: publishHours,
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF367A5B),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Publish hours',
                          style: TextStyle(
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

            
          ],
        ),
      ),
    );
  }
}
