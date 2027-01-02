import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/clinic.dart';
import '../../services/clinic_service.dart';
import '../../services/storage_service.dart';

class BusinessProfileScreen extends StatefulWidget {
  const BusinessProfileScreen({super.key});

  @override
  State<BusinessProfileScreen> createState() => _BusinessProfileScreenState();
}

class _BusinessProfileScreenState extends State<BusinessProfileScreen> {
  final _clinicService = ClinicService();
  final _storageService = StorageService();

  final businessNameController = TextEditingController();
  final phoneController = TextEditingController();
  final emailController = TextEditingController();
  final addressController = TextEditingController();
  final aboutController = TextEditingController();

  bool _loading = true;
  bool _saving = false;
  Clinic? _clinic;
  List<String> _existingPhotoUrls = [];
  final List<PickedImageData> _newPhotos = [];

  @override
  void initState() {
    super.initState();
    _loadClinic();
  }

  @override
  void dispose() {
    businessNameController.dispose();
    phoneController.dispose();
    emailController.dispose();
    addressController.dispose();
    aboutController.dispose();
    super.dispose();
  }

  Future<void> _loadClinic() async {
    try {
      final clinic = await _clinicService.getMyClinic();
      if (!mounted) return;
      if (clinic != null) {
        _clinic = clinic;
        businessNameController.text = clinic.name;
        phoneController.text = clinic.phone ?? '';
        emailController.text = clinic.email ?? '';
        addressController.text = clinic.address ?? '';
        aboutController.text = clinic.about ?? '';
        _existingPhotoUrls = List<String>.from(clinic.photoUrls);
      }
      setState(() => _loading = false);
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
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
      setState(() => _newPhotos.add(picked));
    }
  }

  Widget _profileField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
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
        TextField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          style: const TextStyle(color: Color(0xFF26352D), fontSize: 12),
          decoration: InputDecoration(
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
              borderSide: const BorderSide(color: Color(0xFF367A5B)),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _saveProfile() async {
    if (_clinic == null) return;
    if (businessNameController.text.trim().isEmpty ||
        phoneController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all required fields.')),
      );
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);

    try {
      final allUrls = List<String>.from(_existingPhotoUrls);
      for (final img in _newPhotos) {
        final url = await _storageService.uploadPublicImage(
          bucket: 'clinic-photos',
          image: img,
          prefix: 'clinic',
        );
        allUrls.add(url);
      }

      await _clinicService.updateMyClinic(
        clinicId: _clinic!.id,
        name: businessNameController.text,
        phone: phoneController.text,
        email: emailController.text,
        address: addressController.text,
        about: aboutController.text,
        photoUrls: allUrls,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Clinic profile saved successfully!')),
      );
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not save clinic profile: $e')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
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
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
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
                    const SizedBox(height: 14),
                    const Text(
                      'CLINIC SETTINGS',
                      style: TextStyle(
                        color: Color(0xFF367A5B),
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Business profile',
                      style: TextStyle(
                        color: Color(0xFF26352D),
                        fontSize: 23,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Keep your clinic information up to date.',
                      style: TextStyle(color: Color(0xFF89948D), fontSize: 11),
                    ),
                    const SizedBox(height: 15),

                    GestureDetector(
                      onTap: _pickPhoto,
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE4F0E7),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '＋',
                              style: TextStyle(
                                color: Color(0xFF367A5B),
                                fontSize: 22,
                              ),
                            ),
                            const SizedBox(height: 7),
                            Text(
                              _existingPhotoUrls.isEmpty && _newPhotos.isEmpty
                                  ? 'Add clinic photos'
                                  : 'Add another photo (${_existingPhotoUrls.length + _newPhotos.length} selected)',
                              style: const TextStyle(
                                color: Color(0xFF24543F),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (_existingPhotoUrls.isNotEmpty ||
                                _newPhotos.isNotEmpty) ...[
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 70,
                                child: ListView(
                                  scrollDirection: Axis.horizontal,
                                  children: [
                                    ..._existingPhotoUrls.map(
                                      (url) => Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.network(
                                            url,
                                            width: 70,
                                            height: 70,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                    ..._newPhotos.map(
                                      (img) => Padding(
                                        padding:
                                            const EdgeInsets.only(right: 8),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          child: Image.memory(
                                            img.bytes,
                                            width: 70,
                                            height: 70,
                                            fit: BoxFit.cover,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    _profileField(
                      label: 'BUSINESS NAME',
                      controller: businessNameController,
                    ),
                    const SizedBox(height: 10),
                    _profileField(
                      label: 'PHONE NUMBER',
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 10),
                    _profileField(
                      label: 'EMAIL ADDRESS',
                      controller: emailController,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 10),
                    _profileField(
                      label: 'ADDRESS',
                      controller: addressController,
                    ),
                    const SizedBox(height: 10),
                    _profileField(
                      label: 'ABOUT YOUR CLINIC',
                      controller: aboutController,
                      maxLines: 2,
                    ),
                    const SizedBox(height: 14),

                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        onPressed: _saving ? null : _saveProfile,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF367A5B),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          _saving ? 'Saving...' : 'Save clinic profile',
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
