import 'package:file_picker/file_picker.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/pet.dart';
import '../../services/pet_service.dart';
import '../../services/storage_service.dart';

class MedicalRecordsScreen extends StatefulWidget {
  final Pet pet;

  const MedicalRecordsScreen({super.key, required this.pet});

  @override
  State<MedicalRecordsScreen> createState() => _MedicalRecordsScreenState();
}

class _MedicalRecordsScreenState extends State<MedicalRecordsScreen> {
  final _petService = PetService();
  final _storageService = StorageService();

  bool _loading = true;
  bool _uploading = false;
  List<PetRecord> _records = [];

  @override
  void initState() {
    super.initState();
    _loadRecords();
  }

  Future<void> _loadRecords() async {
    setState(() => _loading = true);
    try {
      final rows = await _petService.getPetRecords(
        widget.pet.id,
        recordType: 'medical_record',
      );
      if (!mounted) return;
      setState(() {
        _records = rows;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _uploadRecord() async {
    final titleController = TextEditingController();
    final title = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.background,
        title: const Text('Medical Record Title'),
        content: TextField(
          controller: titleController,
          decoration: const InputDecoration(
            hintText: 'e.g. Blood Test Report',
            filled: true,
            fillColor: Colors.white,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.button,
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, titleController.text.trim()),
            child: const Text('Choose File'),
          ),
        ],
      ),
    );

    if (title == null || title.isEmpty) return;

    final file = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
    );
    if (file == null) return;

    setState(() => _uploading = true);
    try {
      final bytes = await file.readAsBytes();
      final ext = (file.extension ?? 'pdf').toLowerCase();
      final mime = ext == 'pdf'
          ? 'application/pdf'
          : (ext == 'png' ? 'image/png' : 'image/jpeg');

      final path = await _storageService.uploadPetMedicalDocument(
        petId: widget.pet.id,
        bytes: bytes,
        extension: ext,
        mimeType: mime,
      );

      await _petService.addPetRecord(
        petId: widget.pet.id,
        recordType: 'medical_record',
        title: title,
        fileName: file.name,
        recordDate: DateTime.now(),
        documentUrl: path,
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Medical record uploaded!')),
      );
      await _loadRecords();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Upload failed: $e')),
      );
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _viewRecord(PetRecord record) async {
    if (record.documentUrl == null || record.documentUrl!.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No file attached to this record.')),
      );
      return;
    }

    try {
      final signedUrl = await _storageService
          .getMedicalDocumentSignedUrl(record.documentUrl!);
      if (!mounted) return;

      final isImage = (record.fileName ?? '').toLowerCase().endsWith('.png') ||
          (record.fileName ?? '').toLowerCase().endsWith('.jpg') ||
          (record.fileName ?? '').toLowerCase().endsWith('.jpeg');

      await showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: AppColors.background,
          title: Text(record.title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (isImage)
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.network(signedUrl, height: 220, fit: BoxFit.cover),
                )
              else
                Text(
                  'File: ${record.fileName ?? 'Document'}',
                  style: const TextStyle(fontSize: 12),
                ),
              const SizedBox(height: 10),
              TextButton.icon(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: signedUrl));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Secure download link copied to clipboard.'),
                    ),
                  );
                },
                icon: const Icon(Icons.copy, size: 16),
                label: const Text('Copy Secure Link'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Close'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not open document: $e')),
      );
    }
  }

  Widget _recordCard(PetRecord record) {
    final subtitle = [
      if (record.clinicName?.isNotEmpty == true) record.clinicName!,
      PetRecord.formatShortDate(record.recordDate),
    ].join(' · ');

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
                  record.title,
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
                if (record.fileName != null) ...[
                  const SizedBox(height: 4),
                  Text(
                    record.fileName!,
                    style: const TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 10,
                    ),
                  ),
                ],
              ],
            ),
          ),
          IconButton(
            tooltip: 'View record',
            onPressed: () => _viewRecord(record),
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
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : RefreshIndicator(
                color: AppColors.primary,
                onRefresh: _loadRecords,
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
                        '${widget.pet.name.toUpperCase()} · ${widget.pet.breed.isEmpty ? widget.pet.animalType : widget.pet.breed}',
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (_records.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(
                          child: Text(
                            'No medical records uploaded yet.',
                            style: TextStyle(
                              color: AppColors.secondaryText,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      )
                    else
                      ..._records.map(_recordCard),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        onPressed: _uploading ? null : _uploadRecord,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.button,
                          foregroundColor: AppColors.white,
                          elevation: 0,
                        ),
                        child: Text(
                          _uploading ? 'Uploading...' : 'Upload Medical Record',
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
