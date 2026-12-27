
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../widgets/owner_bottom_navigation.dart';
import '../pets/add_pet_screen.dart';
import 'appointment_confirmation_screen.dart';

class BookAppointmentScreen extends StatefulWidget {
  const BookAppointmentScreen({super.key});

  @override
  State<BookAppointmentScreen> createState() =>
      _BookAppointmentScreenState();
}

class _BookAppointmentScreenState
    extends State<BookAppointmentScreen> {

  String selectedDate = 'Wed 14';
  String selectedTime = '10:30 AM';

  Pet? selectedPet;

  final TextEditingController reasonController =
      TextEditingController(text: 'General check-up');

  final List<String> dates = [
    'Mon 12',
    'Tue 13',
    'Wed 14',
    'Thu 15',
    'Fri 16',
  ];

  final List<String> times = [
    '09:00 AM',
    '10:30 AM',
    '11:30 AM',
    '02:00 PM',
  ];

  @override
  void initState() {
    super.initState();

    if (Pet.pets.isNotEmpty) {
      selectedPet = Pet.pets.first;
    }
  }

  @override
  void dispose() {
    reasonController.dispose();
    super.dispose();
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

  Widget dateOption(String date) {
    final selected = selectedDate == date;

    return GestureDetector(
      onTap: () {
        setState(() => selectedDate = date);
      },
      child: Container(
        width: 60,
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 8,
        ),
        decoration: BoxDecoration(
          color: selected ? AppColors.button : Colors.white,
          border: Border.all(
            color: const Color(0xFFE7EAE5),
          ),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          date,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected
                ? Colors.white
                : const Color(0xFF26352D),
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget timeOption(String time) {
    final selected = selectedTime == time;

    return GestureDetector(
      onTap: () {
        setState(() => selectedTime = time);
      },
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: selected
              ? AppColors.welcomePanel
              : Colors.white,
          border: Border.all(
            color: selected
                ? AppColors.button
                : const Color(0xFFE7EAE5),
          ),
          borderRadius: BorderRadius.circular(9),
        ),
        child: Text(
          time,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected
                ? AppColors.primary
                : const Color(0xFF26352D),
            fontSize: 10,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget petSelector() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 3,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: const Color(0xFFE7EAE5),
        ),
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
          items: Pet.pets.map((pet) {
            return DropdownMenuItem<Pet>(
              value: pet,
              child: Text(
                '${pet.name} · ${pet.animalType}',
                style: const TextStyle(
                  color: Color(0xFF26352D),
                  fontSize: 12,
                ),
              ),
            );
          }).toList(),
          onChanged: (pet) {
            setState(() => selectedPet = pet);
          },
        ),
      ),
    );
  }

  void _confirmAppointment() {
    if (selectedPet == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please add and select a pet first.'),
        ),
      );
      return;
    }

    if (reasonController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a reason for your visit.'),
        ),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AppointmentConfirmationScreen(
          selectedDate: selectedDate,
          selectedTime: selectedTime,
          reason: reasonController.text.trim(),
          pet: selectedPet!,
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
                      style: TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Selected clinic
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
                            'Greenwood Animal Clinic',
                            style: TextStyle(
                              color: Color(0xFF26352D),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'Veterinary clinic · 1.2 km away',
                            style: TextStyle(
                              color: Color(0xFF89948D),
                              fontSize: 11,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            'SELECTED',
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

                    // Pet selection
                    sectionLabel('SELECT YOUR PET'),

                    const SizedBox(height: 10),

                    petSelector(),

                    const SizedBox(height: 18),

                    sectionLabel('CHOOSE A DATE'),

                    const SizedBox(height: 10),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: dates.map((date) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: dateOption(date),
                          );
                        }).toList(),
                      ),
                    ),

                    const SizedBox(height: 18),

                    sectionLabel('AVAILABLE TIMES'),

                    const SizedBox(height: 10),

                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: times.map((time) {
                          return Padding(
                            padding: const EdgeInsets.only(right: 8),
                            child: timeOption(time),
                          );
                        }).toList(),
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
                          borderSide: const BorderSide(
                            color: Color(0xFFE7EAE5),
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: const BorderSide(
                            color: Color(0xFFE7EAE5),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      height: 43,
                      child: ElevatedButton(
                        onPressed: _confirmAppointment,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.button,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Confirm appointment',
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
      bottomNavigationBar: const OwnerBottomNavigation(
        currentIndex: 2,
      ),
    );
  }
}
