
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../pets/add_pet_screen.dart';

class MedicalRecordsScreen extends StatelessWidget {
  final Pet pet;

  const MedicalRecordsScreen({
    super.key,
    required this.pet,
  });

  Widget _record(
    BuildContext context,
    String title,
    String subtitle,
    String fileLabel,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.description_outlined,
            color: AppColors.button,
            size: 25,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  fileLabel,
                  style: const TextStyle(
                    color: AppColors.secondaryText,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'View record',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    '$title will open when document storage is connected.',
                  ),
                ),
              );
            },
            icon: const Icon(
              Icons.chevron_right,
              color: AppColors.secondaryText,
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
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        elevation: 0,
        title: const Text('Medical records'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Text(
              'Your pet’s health documents in one place.',
              style: TextStyle(
                color: AppColors.secondaryText,
                fontSize: 12,
              ),
            ),

            const SizedBox(height: 17),

            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(color: AppColors.border),
              ),
              child: Text(
                '${pet.name.toUpperCase()} · ${pet.breed.isEmpty ? pet.animalType : pet.breed}',
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),

            const SizedBox(height: 12),

            _record(
              context,
              'General check-up',
              'Dr. Anaya Naik · 12 Dec 2026',
              'Prescription and visit notes · PDF',
            ),

            _record(
              context,
              'Blood test report',
              'City Pet Clinic · 18 Sep 2026',
              'Lab report · PDF',
            ),

            _record(
              context,
              'Vaccination certificate',
              '14 Aug 2026',
              'PDF',
            ),

            const SizedBox(height: 8),

            SizedBox(
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Document upload will be connected with backend storage later.',
                      ),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.button,
                  foregroundColor: AppColors.white,
                  elevation: 0,
                ),
                child: const Text('Upload Medical Record'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
