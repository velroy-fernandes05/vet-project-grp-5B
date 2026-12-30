import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/clinic.dart';
import '../../models/pet.dart';
import '../../services/appointment_service.dart';
import '../../services/clinic_service.dart';
import '../../services/pet_service.dart';
import '../../widgets/owner_bottom_navigation.dart';
import 'appointment_confirmation_screen.dart';

class BookAppointmentScreen extends StatefulWidget {
  final String? preselectedClinicId;

  const BookAppointmentScreen({super.key, this.preselectedClinicId});

  @override
  State<BookAppointmentScreen> createState() => _BookAppointmentScreenState();
}

class _BookAppointmentScreenState extends State<BookAppointmentScreen> {
  final _clinicService = ClinicService();
  final _petService = PetService();
  final _appointmentService = AppointmentService();
  final TextEditingController reasonController =
      TextEditingController(text: 'General check-up');

  bool _loading = true;
  bool _submitting = false;

  List<Clinic> _clinics = [];
  Clinic? _selectedClinic;
  List<ClinicHour> _clinicHours = [];
  List<Pet> _pets = [];
  Pet? selectedPet;

  late List<DateTime> _dates;
  late DateTime _selectedDate;
  String? _selectedTimePg;

  @override
  void initState() {
    super.initState();
    final today = DateTime.now();
    _dates = List.generate(
      7,
      (i) => DateTime(today.year, today.month, today.day + i),
    );
    _selectedDate = _dates.first;
    _loadData();
  }

  @override
  void dispose() {
    reasonController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final results = await Future.wait([
        _clinicService.getVetClinics(),
        _petService.getMyPets(),
      ]);

      final clinics = results[0] as List<Clinic>;
      final pets = results[1] as List<Pet>;

      Clinic? chosenClinic;
      if (widget.preselectedClinicId != null) {
        final match =
            clinics.where((c) => c.id == widget.preselectedClinicId).toList();
        if (match.isNotEmpty) chosenClinic = match.first;
      }
      chosenClinic ??= clinics.isNotEmpty ? clinics.first : null;

      List<ClinicHour> hours = [];
      if (chosenClinic != null) {
        hours = await _clinicService.getClinicHours(chosenClinic.id);
      }

      if (!mounted) return;
      setState(() {
        _clinics = clinics;
        _selectedClinic = chosenClinic;
        _clinicHours = hours;
        _pets = pets;
        selectedPet = pets.isNotEmpty ? pets.first : null;
        _loading = false;
      });
      _syncSlots();
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _selectClinic(Clinic clinic) async {
    setState(() {
      _selectedClinic = clinic;
      _loading = true;
    });
    final hours = await _clinicService.getClinicHours(clinic.id);
    if (!mounted) return;
    setState(() {
      _clinicHours = hours;
      _loading = false;
    });
    _syncSlots();
  }

  String _weekdayName(DateTime date) {
    const names = [
      'Monday', 'Tuesday', 'Wednesday', 'Thursday',
      'Friday', 'Saturday', 'Sunday',
    ];
    return names[date.weekday - 1];
  }

  String _shortDate(DateTime date) {
    const wd = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
    return '${wd[date.weekday - 1]} ${date.day}';
  }

  List<String> _slotsForDate() {
    final dayName = _weekdayName(_selectedDate);
    final match = _clinicHours.where((h) => h.dayOfWeek == dayName).toList();
    if (match.isEmpty || !match.first.isOpen) return [];

    final openMin =
        match.first.openTime.hour * 60 + match.first.openTime.minute;
    final closeMin =
        match.first.closeTime.hour * 60 + match.first.closeTime.minute;

    final slots = <String>[];
    for (int m = openMin; m < closeMin; m += 90) {
      final h = (m ~/ 60).toString().padLeft(2, '0');
      final min = (m % 60).toString().padLeft(2, '0');
      slots.add('$h:$min:00');
    }
    return slots;
  }

  void _syncSlots() {
    final slots = _slotsForDate();
    setState(() {
      if (slots.isEmpty) {
        _selectedTimePg = null;
      } else if (_selectedTimePg == null || !slots.contains(_selectedTimePg)) {
        _selectedTimePg = slots.first;
      }
    });
  }

  String _formatSlotLabel(String pgTime) {
    final parts = pgTime.split(':');
    final h24 = int.tryParse(parts[0]) ?? 9;
    final min = parts[1];
    final period = h24 >= 12 ? 'PM' : 'AM';
    final h12 = h24 % 12 == 0 ? 12 : h24 % 12;
    return '${h12.toString().padLeft(2, '0')}:$min $period';
  }

  Widget sectionLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Color(0xFF26352D),
        fontSize: 10,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget dateOption(DateTime date) {
    final selected = _selectedDate == date;
    return GestureDetector(
      onTap: () {
        setState(() => _selectedDate = date);
        _syncSlots();
      },
      child: Container(
        width: 64,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        decoration: BoxDecoration(
          color: selected ? AppColors.button : Colors.white,
          border: Border.all(color: const Color(0xFFE7EAE5)),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          _shortDate(date),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? Colors.white : const Color(0xFF26352D),
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget timeOption(String pgTime) {
    final selected = _selectedTimePg == pgTime;
    return GestureDetector(
      onTap: () => setState(() => _selectedTimePg = pgTime),
      child: Container(
        width: 140,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selected ? AppColors.welcomePanel : Colors.white,
          border: Border.all(
            color: selected ? AppColors.button : const Color(0xFFE7EAE5),
          ),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          _formatSlotLabel(pgTime),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected ? AppColors.primary : const Color(0xFF26352D),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget petSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 3),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE7EAE5)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<Pet>(
          value: selectedPet,
          isExpanded: true,
          hint: const Text('Choose your pet'),
          icon: const Icon(
            Icons.keyboard_arrow_down,
            color: Color(0xFF367A5B),
          ),
          items: _pets.map((pet) {
            return DropdownMenuItem<Pet>(
              value: pet,
              child: Text(
                '${pet.name} · ${pet.animalType}',
                style: const TextStyle(color: Color(0xFF26352D), fontSize: 12),
              ),
            );
          }).toList(),
          onChanged: (pet) => setState(() => selectedPet = pet),
        ),
      ),
    );
  }

  Future<void> _confirmAppointment() async {
    if (_selectedClinic == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a clinic first.')),
      );
      return;
    }
    if (selectedPet == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add and select a pet first.')),
      );
      return;
    }
    if (_selectedTimePg == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Clinic is closed on this date.')),
      );
      return;
    }
    if (reasonController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a reason for your visit.')),
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      final created = await _appointmentService.createAppointment(
        petId: selectedPet!.id,
        clinicId: _selectedClinic!.id,
        appointmentDate: _selectedDate,
        appointmentTimePg: _selectedTimePg!,
        reason: reasonController.text.trim(),
      );

      if (!mounted) return;
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AppointmentConfirmationScreen(
            appointment: created,
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not create appointment: $e')),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final slots = _slotsForDate();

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
                      'VETERINARY CARE',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Book an appointment',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Choose a clinic, date and available time.',
                      style: TextStyle(color: Color(0xFF89948D), fontSize: 11),
                    ),
                    const SizedBox(height: 18),

                    sectionLabel('CHOOSE A CLINIC'),
                    const SizedBox(height: 8),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _clinics.map((clinic) {
                          final selected = _selectedClinic?.id == clinic.id;
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: GestureDetector(
                              onTap: () => _selectClinic(clinic),
                              child: Container(
                                width: 220,
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? AppColors.welcomePanel
                                      : Colors.white,
                                  border: Border.all(
                                    color: selected
                                        ? AppColors.button
                                        : const Color(0xFFE7EAE5),
                                  ),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      clinic.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Color(0xFF26352D),
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      clinic.address ?? 'Veterinary clinic',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Color(0xFF89948D),
                                        fontSize: 11,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      selected ? 'SELECTED' : 'TAP TO SELECT',
                                      style: const TextStyle(
                                        color: Color(0xFF367A5B),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ),
                    const SizedBox(height: 18),

                    sectionLabel('SELECT YOUR PET'),
                    const SizedBox(height: 10),
                    petSelector(),
                    const SizedBox(height: 18),

                    sectionLabel('CHOOSE A DATE'),
                    const SizedBox(height: 10),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: _dates
                            .map(
                              (date) => Padding(
                                padding: const EdgeInsets.only(right: 6),
                                child: dateOption(date),
                              ),
                            )
                            .toList(),
                      ),
                    ),
                    const SizedBox(height: 18),

                    sectionLabel('AVAILABLE TIMES'),
                    const SizedBox(height: 10),
                    if (slots.isEmpty)
                      const Text(
                        'Clinic is closed on this day.',
                        style:
                            TextStyle(color: Color(0xFF89948D), fontSize: 11),
                      )
                    else
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: slots
                              .map(
                                (slot) => Padding(
                                  padding: const EdgeInsets.only(right: 8),
                                  child: timeOption(slot),
                                ),
                              )
                              .toList(),
                        ),
                      ),
                    const SizedBox(height: 18),

                    const Text(
                      'REASON FOR VISIT',
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 7),
                    TextField(
                      controller: reasonController,
                      style: const TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 12,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 11,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              const BorderSide(color: Color(0xFFE7EAE5)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide:
                              const BorderSide(color: Color(0xFFE7EAE5)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      height: 43,
                      child: ElevatedButton(
                        onPressed: _submitting ? null : _confirmAppointment,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.button,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          _submitting ? 'Booking...' : 'Confirm appointment',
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
      bottomNavigationBar: const OwnerBottomNavigation(currentIndex: 2),
    );
  }
}
