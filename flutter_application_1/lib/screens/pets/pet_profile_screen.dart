
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../widgets/owner_bottom_navigation.dart';
import 'add_pet_screen.dart';

import '../health/medical_records_screen.dart';
import '../health/vaccination_history_screen.dart';
import '../pets/pet_appointments_screen.dart';

class PetProfileScreen extends StatelessWidget {
  final Pet pet;

  const PetProfileScreen({super.key, required this.pet});

  Widget _detailField(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Color(0xFF89948D),
            fontSize: 9,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color(0xFFE7EAE5)),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            value.isEmpty ? 'Not provided' : value,
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  
Widget _recordCard(
    BuildContext context,
    String title,
    String subtitle,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        foregroundColor: const Color(0xFF24543F),
        title: const Text('Pet Profile'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'MY PETS',
                style: TextStyle(
                  color: Color(0xFF367A5B),
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                "${pet.name}'s profile",
                style: const TextStyle(
                  color: Color(0xFF26352D),
                  fontSize: 23,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "Your pet's details and health history.",
                style: TextStyle(
                  color: Color(0xFF89948D),
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 18),

              Container(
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
                      pet.name,
                      style: const TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${pet.breed.isEmpty ? pet.animalType : pet.breed} · ${pet.gender}',
                      style: const TextStyle(
                        color: Color(0xFF89948D),
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              _detailField('ANIMAL TYPE', pet.animalType),
              const SizedBox(height: 12),
              _detailField('BREED', pet.breed),
              const SizedBox(height: 12),
              _detailField('GENDER', pet.gender),
              const SizedBox(height: 12),
              _detailField('DATE OF BIRTH', pet.dateOfBirth),
              const SizedBox(height: 12),
              _detailField('WEIGHT', pet.weight),

              const SizedBox(height: 18),
              const Text(
                'HEALTH & RECORDS',
                style: TextStyle(
                  color: Color(0xFF26352D),
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 12),

              _recordCard(
                context,
                'Vaccinations',
                'View vaccination history',
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => VaccinationHistoryScreen(pet: pet),
                    ),
                  );
                },
              ),

              const SizedBox(height: 10),

              _recordCard(
                context,
                'Appointments',
                'View upcoming and completed appointments',
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => PetAppointmentsScreen(pet: pet),
                    ),
                  );
                },
              ),

              const SizedBox(height: 10),

              _recordCard(
                context,
                'Medical records',
                'View saved medical documents',
                () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MedicalRecordsScreen(pet: pet),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const OwnerBottomNavigation(currentIndex: 1),
    );
  }
}
