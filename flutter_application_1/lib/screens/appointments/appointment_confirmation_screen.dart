import '../pets/add_pet_screen.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

import '../home/home_dashboard_screen.dart';


class AppointmentConfirmationScreen extends StatelessWidget {
  final String selectedDate;
  final String selectedTime;
  final String reason;
  final Pet pet;

  const AppointmentConfirmationScreen({
    super.key,
    required this.selectedDate,
    required this.selectedTime,
    required this.reason,
    required this.pet,
  });

  Widget _bookingCard(String title, String value) {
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
            title,
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: Color(0xFF89948D),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  void _goToHome(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (context) => const HomeDashboardScreen(),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            24, 20, 24, 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Confirmation panel
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.welcomePanel,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      color: AppColors.button,
                      size: 36,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Appointment requested',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 19,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: 7),
                    Text(
                      'Your request has been sent to the clinic.',
                      style: TextStyle(
                        color: AppColors.secondaryText,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              const Text(
                'YOUR BOOKING',
                style: TextStyle(
                  color: AppColors.button,
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'Appointment details',
                style: TextStyle(
                  color: Color(0xFF26352D),
                  fontSize: 23,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'The clinic will notify you when it responds.',
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 11,
                ),
              ),

              const SizedBox(height: 16),

              _bookingCard(
                'Greenwood Animal Clinic',
                'Veterinary clinic · Margao, Goa',
              ),

              const SizedBox(height: 10),

              _bookingCard(
                'Date & time',
                '$selectedDate · $selectedTime',
              ),

              const SizedBox(height: 10),

              _bookingCard(
                'Pet',
                '${pet.name} · ${pet.breed}',
              ),

              const SizedBox(height: 10),

              _bookingCard(
                'Visit reason',
                reason,
              ),

              const SizedBox(height: 20),

              // Back to home button
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: () => _goToHome(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Back to home',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              const Center(
                child: Text(
                  'Thank you for taking care of your pet!',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF89948D),
                    fontSize: 10,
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
