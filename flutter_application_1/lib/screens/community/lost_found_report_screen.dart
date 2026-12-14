
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

class LostFoundReportScreen extends StatefulWidget {
  const LostFoundReportScreen({super.key});

  @override
  State<LostFoundReportScreen> createState() =>
      _LostFoundReportScreenState();
}

class _LostFoundReportScreenState
    extends State<LostFoundReportScreen> {
  String selectedType = 'Lost';

  final animalController =
      TextEditingController(text: 'Dog');

  final descriptionController =
      TextEditingController(
        text: 'Golden retriever, blue collar',
      );

  final locationController = TextEditingController();

  final contactController =
      TextEditingController(text: '+91 98765 43210');

  @override
  void dispose() {
    animalController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    contactController.dispose();
    super.dispose();
  }

  Widget _reportTypeButton(String type) {
    final selected = selectedType == type;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedType = type;
          });
        },
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: selected
                ? AppColors.button
                : Colors.white,
            border: Border.all(
              color: const Color(0xFFE7EAE5),
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            type,
            style: TextStyle(
              color: selected
                  ? Colors.white
                  : AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _formField({
    required String label,
    required TextEditingController controller,
    String hint = '',
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AppColors.secondaryText,
            fontSize: 9,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 5),
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: const TextStyle(
            color: Color(0xFF26352D),
            fontSize: 12,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 11,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(11),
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
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(
                color: AppColors.button,
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _submitReport() {
    if (animalController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty ||
        locationController.text.trim().isEmpty ||
        contactController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please complete all report details.',
          ),
        ),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$selectedType report details are ready.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(
            24, 12, 24, 20,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button
              GestureDetector(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Row(
                  children: [
                    Icon(
                      Icons.arrow_back,
                      size: 18,
                      color: Color(0xFF26352D),
                    ),
                    SizedBox(width: 6),
                    Text(
                      'Back',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Header
              const Text(
                'COMMUNITY',
                style: TextStyle(
                  color: AppColors.button,
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'Create a report',
                style: TextStyle(
                  color: Color(0xFF26352D),
                  fontSize: 23,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 4),

              const Text(
                'Help reunite a pet with their family.',
                style: TextStyle(
                  color: AppColors.secondaryText,
                  fontSize: 11,
                ),
              ),

              const SizedBox(height: 15),

              // Photo upload area
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'Photo picker will be implemented later.',
                      ),
                    ),
                  );
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.welcomePanel,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        '+',
                        style: TextStyle(
                          color: AppColors.button,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 7),
                      Text(
                        'Upload a clear pet photo',
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'JPG or PNG',
                        style: TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 9,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 12),

              // Lost / Found selector
              Row(
                children: [
                  _reportTypeButton('Lost'),
                  const SizedBox(width: 8),
                  _reportTypeButton('Found'),
                ],
              ),

              const SizedBox(height: 12),

              // Animal type
              _formField(
                label: 'ANIMAL TYPE',
                controller: animalController,
                hint: 'Enter animal type',
              ),

              const SizedBox(height: 11),

              // Description
              _formField(
                label: 'DESCRIPTION',
                controller: descriptionController,
                hint: 'Describe the pet',
                maxLines: 2,
              ),

              const SizedBox(height: 11),

              // Last location
              _formField(
                label: 'LAST LOCATION',
                controller: locationController,
                hint: 'Enter last seen / found location',
              ),

              const SizedBox(height: 11),

              // Contact
              _formField(
                label: 'CONTACT NUMBER',
                controller: contactController,
                hint: 'Enter contact number',
                keyboardType: TextInputType.phone,
              ),

              const SizedBox(height: 14),

              // Submit button
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: _submitReport,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Submit report',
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
    );
  }
}
