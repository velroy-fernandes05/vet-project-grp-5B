
import 'package:material_ui/material_ui.dart';

class Pet {
  final String name;
  final String animalType;
  final String breed;
  final String gender;
  final String dateOfBirth;
  final String weight;

  const Pet({
    required this.name,
    required this.animalType,
    required this.breed,
    required this.gender,
    required this.dateOfBirth,
    required this.weight,
  });

  static final List<Pet> pets = [
    const Pet(
      name: 'Milo',
      animalType: 'Dog',
      breed: 'Golden Retriever',
      gender: 'Male',
      dateOfBirth: 'Not provided',
      weight: 'Not provided',
    ),
  ];
}

class AddPetScreen extends StatefulWidget {
  const AddPetScreen({super.key});

  @override
  State<AddPetScreen> createState() => _AddPetScreenState();
}

class _AddPetScreenState extends State<AddPetScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _breedController = TextEditingController();
  final _weightController = TextEditingController();

  String _animalType = 'Dog';
  String _gender = 'Male';
  DateTime? _dateOfBirth;

  final Color green = const Color(0xFF367A5B);
  final Color cream = const Color(0xFFFAF8F2);
  final Color borderColor = const Color(0xFFE7EAE5);

  @override
  void dispose() {
    _nameController.dispose();
    _breedController.dispose();
    _weightController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (!mounted) return;

    if (selected != null) {
      setState(() => _dateOfBirth = selected);
    }
  }

  void _savePet() {
    if (!_formKey.currentState!.validate()) return;

    final pet = Pet(
      name: _nameController.text.trim(),
      animalType: _animalType,
      breed: _breedController.text.trim(),
      gender: _gender,
      dateOfBirth: _dateOfBirth == null
          ? 'Not provided'
          : '${_dateOfBirth!.day}/${_dateOfBirth!.month}/${_dateOfBirth!.year}',
      weight: _weightController.text.trim().isEmpty
          ? 'Not provided'
          : '${_weightController.text.trim()} kg',
    );

    Navigator.pop(context, pet);
  }

  InputDecoration _decoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(
        color: Color(0xFF89948D),
        fontSize: 14,
      ),
      prefixIcon: Icon(icon, color: green),

      // White input background
      filled: true,
      fillColor: Colors.white,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: borderColor),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(color: borderColor),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide(
          color: green,
          width: 1.5,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,

      appBar: AppBar(
        title: const Text('Add New Pet'),
        backgroundColor: cream,
        foregroundColor: const Color(0xFF24543F),
        elevation: 0,
      ),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Center(
              child: CircleAvatar(
                radius: 45,
                backgroundColor: green.withValues(alpha: 0.12),
                child: Icon(
                  Icons.pets,
                  size: 42,
                  color: green,
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Center(
              child: Text(
                'Pet Information',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF26352D),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // Pet Name
            TextFormField(
              controller: _nameController,
              decoration: _decoration(
                'Pet Name',
                Icons.pets,
              ),
              validator: (value) =>
                  value == null || value.trim().isEmpty
                      ? 'Enter your pet name'
                      : null,
            ),

            const SizedBox(height: 16),

            // Animal Type
            DropdownButtonFormField<String>(
              initialValue: _animalType,
              decoration: _decoration(
                'Animal Type',
                Icons.category,
              ),
              dropdownColor: Colors.white,
              items: ['Dog', 'Cat', 'Bird', 'Rabbit', 'Other']
                  .map(
                    (type) => DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _animalType = value);
                }
              },
            ),

            const SizedBox(height: 16),

            // Breed
            TextFormField(
              controller: _breedController,
              decoration: _decoration(
                'Breed',
                Icons.info_outline,
              ),
            ),

            const SizedBox(height: 16),

            // Gender
            DropdownButtonFormField<String>(
              initialValue: _gender,
              decoration: _decoration(
                'Gender',
                Icons.wc,
              ),
              dropdownColor: Colors.white,
              items: ['Male', 'Female', 'Unknown']
                  .map(
                    (gender) => DropdownMenuItem(
                      value: gender,
                      child: Text(gender),
                    ),
                  )
                  .toList(),
              onChanged: (value) {
                if (value != null) {
                  setState(() => _gender = value);
                }
              },
            ),

            const SizedBox(height: 16),

            // Date of Birth
            InkWell(
              onTap: _selectDate,
              borderRadius: BorderRadius.circular(14),
              child: InputDecorator(
                decoration: _decoration(
                  'Date of Birth',
                  Icons.calendar_today,
                ),
                child: Text(
                  _dateOfBirth == null
                      ? 'Select date of birth'
                      : '${_dateOfBirth!.day}/${_dateOfBirth!.month}/${_dateOfBirth!.year}',
                  style: TextStyle(
                    color: _dateOfBirth == null
                        ? const Color(0xFF89948D)
                        : const Color(0xFF26352D),
                    fontSize: 14,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Weight
            TextFormField(
              controller: _weightController,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: _decoration(
                'Weight (kg)',
                Icons.monitor_weight,
              ),
            ),

            const SizedBox(height: 28),

            // Save Pet Button
            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _savePet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: green,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: const Text(
                  'Save Pet',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
