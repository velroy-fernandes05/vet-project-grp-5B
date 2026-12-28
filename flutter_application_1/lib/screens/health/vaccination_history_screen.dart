
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../pets/add_pet_screen.dart';

class Vaccination {
  final String name;
  final String dateGiven;
  final String nextDue;
  final String clinic;

  const Vaccination({
    required this.name,
    required this.dateGiven,
    required this.nextDue,
    required this.clinic,
  });
}

class VaccinationHistoryScreen extends StatefulWidget {
  final Pet pet;

  const VaccinationHistoryScreen({
    super.key,
    required this.pet,
  });

  @override
  State<VaccinationHistoryScreen> createState() =>
      _VaccinationHistoryScreenState();
}

class _VaccinationHistoryScreenState
    extends State<VaccinationHistoryScreen> {

  final List<Vaccination> _vaccinations = [
    const Vaccination(
      name: 'Rabies vaccine',
      dateGiven: '14 Aug 2026',
      nextDue: '14 Aug 2027',
      clinic: 'Greenwood Animal Clinic',
    ),
    const Vaccination(
      name: 'DHPP booster',
      dateGiven: '20 Mar 2026',
      nextDue: '20 Mar 2027',
      clinic: 'City Pet Clinic',
    ),
  ];

  final _nameController = TextEditingController();
  final _givenController = TextEditingController();
  final _dueController = TextEditingController();
  final _clinicController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _givenController.dispose();
    _dueController.dispose();
    _clinicController.dispose();
    super.dispose();
  }


  Widget _line(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 75,
            child: Text(
              label,
              style: const TextStyle(
                color: AppColors.secondaryText,
                fontSize: 11,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 11,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(Vaccination vaccination) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            vaccination.name,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 9),
          _line('Given', vaccination.dateGiven),
          _line('Next due', vaccination.nextDue),
          _line('Clinic', vaccination.clinic),
          const Row(
            children: [
              Icon(
                Icons.check_circle,
                color: AppColors.button,
                size: 14,
              ),
              SizedBox(width: 5),
              Text(
                'Recorded',
                style: TextStyle(
                  color: AppColors.button,
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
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
        title: const Text('Vaccination history'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.pet.name.toUpperCase()}  ·  '
                    '${widget.pet.breed.isEmpty ? widget.pet.animalType : widget.pet.breed}',
                    style: const TextStyle(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    '${_vaccinations.length} vaccination records',
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            if (_vaccinations.isEmpty)
              const Padding(
                padding: EdgeInsets.all(25),
                child: Center(
                  child: Text('No vaccination records yet.'),
                ),
              )
            else
              ..._vaccinations.map(_card),

            const SizedBox(height: 8),

            Container(
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.border),
              ),
              child: const Text(
                'Remember to keep your pet’s vaccinations up to date.',
                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 12,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
