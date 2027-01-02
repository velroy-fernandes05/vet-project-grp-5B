import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/pet.dart';
import '../../services/pet_service.dart';

class VaccinationHistoryScreen extends StatefulWidget {
  final Pet pet;

  const VaccinationHistoryScreen({super.key, required this.pet});

  @override
  State<VaccinationHistoryScreen> createState() =>
      _VaccinationHistoryScreenState();
}

class _VaccinationHistoryScreenState extends State<VaccinationHistoryScreen> {
  final _petService = PetService();
  bool _loading = true;
  List<PetRecord> _vaccinations = [];

  @override
  void initState() {
    super.initState();
    _loadVaccinations();
  }

  Future<void> _loadVaccinations() async {
    setState(() => _loading = true);
    try {
      final rows = await _petService.getPetRecords(
        widget.pet.id,
        recordType: 'vaccination',
      );
      if (!mounted) return;
      setState(() {
        _vaccinations = rows;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _addVaccinationDialog() async {
    final nameController = TextEditingController();
    final clinicController = TextEditingController();
    final notesController = TextEditingController();
    DateTime givenDate = DateTime.now();
    DateTime? nextDueDate;

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          backgroundColor: AppColors.background,
          title: const Text('Add Vaccination'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: 'Vaccine name (e.g. Rabies)',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: clinicController,
                  decoration: const InputDecoration(
                    labelText: 'Clinic name (optional)',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Given: ${PetRecord.formatShortDate(givenDate)}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate: givenDate,
                          firstDate: DateTime(2005),
                          lastDate: DateTime.now(),
                        );
                        if (picked != null) {
                          setDialogState(() => givenDate = picked);
                        }
                      },
                      child: const Text('Change'),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Next due: ${PetRecord.formatShortDate(nextDueDate)}',
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                    TextButton(
                      onPressed: () async {
                        final picked = await showDatePicker(
                          context: ctx,
                          initialDate:
                              DateTime.now().add(const Duration(days: 365)),
                          firstDate: DateTime.now(),
                          lastDate:
                              DateTime.now().add(const Duration(days: 3650)),
                        );
                        if (picked != null) {
                          setDialogState(() => nextDueDate = picked);
                        }
                      },
                      child: const Text('Pick'),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: notesController,
                  decoration: const InputDecoration(
                    labelText: 'Notes (optional)',
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.button,
                foregroundColor: Colors.white,
              ),
              onPressed: () async {
                if (nameController.text.trim().isEmpty) return;
                await _petService.addPetRecord(
                  petId: widget.pet.id,
                  recordType: 'vaccination',
                  title: nameController.text.trim(),
                  clinicName: clinicController.text.trim(),
                  notes: notesController.text.trim(),
                  recordDate: givenDate,
                  nextDueDate: nextDueDate,
                );
                if (ctx.mounted) Navigator.pop(ctx, true);
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );

    if (saved == true) _loadVaccinations();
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
              style: const TextStyle(color: AppColors.primary, fontSize: 11),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(PetRecord vaccination) {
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
            vaccination.title,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 9),
          _line('Given', PetRecord.formatShortDate(vaccination.recordDate)),
          _line('Next due', PetRecord.formatShortDate(vaccination.nextDueDate)),
          if (vaccination.clinicName?.isNotEmpty == true)
            _line('Clinic', vaccination.clinicName!),
          const Row(
            children: [
              Icon(Icons.check_circle, color: AppColors.button, size: 14),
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
        actions: [
          IconButton(
            tooltip: 'Add vaccination',
            onPressed: _addVaccinationDialog,
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : RefreshIndicator(
                color: AppColors.primary,
                onRefresh: _loadVaccinations,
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
                        style: TextStyle(color: AppColors.primary, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
