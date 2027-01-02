import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../services/auth_service.dart';
import '../../services/community_service.dart';
import '../../services/storage_service.dart';
import 'report_submitted_screen.dart';

class LostFoundReportScreen extends StatefulWidget {
  const LostFoundReportScreen({super.key});

  @override
  State<LostFoundReportScreen> createState() => _LostFoundReportScreenState();
}

class _LostFoundReportScreenState extends State<LostFoundReportScreen> {
  final _communityService = CommunityService();
  final _storageService = StorageService();
  final _authService = AuthService();

  String selectedType = 'Lost';
  PickedImageData? _selectedPhoto;
  bool _submitting = false;

  final animalController = TextEditingController(text: 'Dog');
  final descriptionController = TextEditingController();
  final locationController = TextEditingController();
  final contactController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _prefill();
  }

  Future<void> _prefill() async {
    try {
      final profile = await _authService.getCurrentProfile();
      if (!mounted || profile == null) return;
      if (contactController.text.isEmpty && profile.phone != null) {
        contactController.text = profile.phone!;
      }
      if (locationController.text.isEmpty && profile.location != null) {
        locationController.text = profile.location!;
      }
    } catch (_) {}
  }

  @override
  void dispose() {
    animalController.dispose();
    descriptionController.dispose();
    locationController.dispose();
    contactController.dispose();
    super.dispose();
  }

  Future<void> _pickPhoto() async {
    final source = await showModalBottomSheet<ImageSource>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: const Text('Choose from Gallery'),
              onTap: () => Navigator.pop(ctx, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined),
              title: const Text('Take a Photo'),
              onTap: () => Navigator.pop(ctx, ImageSource.camera),
            ),
          ],
        ),
      ),
    );
    if (source == null) return;

    final picked = await _storageService.pickImage(source: source);
    if (picked != null && mounted) {
      setState(() => _selectedPhoto = picked);
    }
  }

  Widget _reportTypeButton(String type) {
    final selected = selectedType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedType = type),
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: selected ? AppColors.button : Colors.white,
            border: Border.all(color: const Color(0xFFE7EAE5)),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(
            type,
            style: TextStyle(
              color: selected ? Colors.white : AppColors.primary,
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
          style: const TextStyle(color: Color(0xFF26352D), fontSize: 12),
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
              borderSide: const BorderSide(color: Color(0xFFE7EAE5)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: Color(0xFFE7EAE5)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.button),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _submitReport() async {
    if (animalController.text.trim().isEmpty ||
        descriptionController.text.trim().isEmpty ||
        locationController.text.trim().isEmpty ||
        contactController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please complete all report details.')),
      );
      return;
    }

    setState(() => _submitting = true);
    try {
      String? photoUrl;
      if (_selectedPhoto != null) {
        photoUrl = await _storageService.uploadPublicImage(
          bucket: 'report-photos',
          image: _selectedPhoto!,
          prefix: 'report',
        );
      }

      final created = await _communityService.createReport(
        reportType: selectedType,
        animalType: animalController.text,
        description: descriptionController.text,
        location: locationController.text,
        contactNumber: contactController.text,
        photoUrl: photoUrl,
      );

      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => ReportSubmittedScreen(
            reportId: created.id.substring(0, 8).toUpperCase(),
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not submit report: $e')),
      );
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Row(
                  children: [
                    Icon(Icons.arrow_back, size: 18, color: Color(0xFF26352D)),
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
                style: TextStyle(color: AppColors.secondaryText, fontSize: 11),
              ),
              const SizedBox(height: 15),

              GestureDetector(
                onTap: _pickPhoto,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.welcomePanel,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: _selectedPhoto == null
                      ? const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.memory(
                                _selectedPhoto!.bytes,
                                height: 160,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'Photo selected · Tap to change',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () =>
                                      setState(() => _selectedPhoto = null),
                                  child: const Text('Remove'),
                                ),
                              ],
                            ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 12),

              Row(
                children: [
                  _reportTypeButton('Lost'),
                  const SizedBox(width: 8),
                  _reportTypeButton('Found'),
                ],
              ),
              const SizedBox(height: 12),

              _formField(
                label: 'ANIMAL TYPE',
                controller: animalController,
                hint: 'Enter animal type',
              ),
              const SizedBox(height: 11),
              _formField(
                label: 'DESCRIPTION',
                controller: descriptionController,
                hint: 'Describe the pet (breed, collar, color)',
                maxLines: 2,
              ),
              const SizedBox(height: 11),
              _formField(
                label: 'LAST LOCATION',
                controller: locationController,
                hint: 'Enter last seen / found location',
              ),
              const SizedBox(height: 11),
              _formField(
                label: 'CONTACT NUMBER',
                controller: contactController,
                hint: 'Enter contact number',
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 14),

              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton(
                  onPressed: _submitting ? null : _submitReport,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    _submitting ? 'Submitting...' : 'Submit report',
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
    );
  }
}
