import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_dropzone/flutter_dropzone.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/appointment.dart';
import '../../models/clinic.dart';
import '../../models/pet.dart';
import '../../services/appointment_service.dart';
import '../../services/clinic_service.dart';
import '../../services/pet_service.dart';
import '../../services/storage_service.dart';

class ClinicAppointmentsScreen extends StatefulWidget {
  const ClinicAppointmentsScreen({super.key});

  @override
  State<ClinicAppointmentsScreen> createState() =>
      _ClinicAppointmentsScreenState();
}

class _ClinicAppointmentsScreenState extends State<ClinicAppointmentsScreen> {
  final _clinicService = ClinicService();
  final _appointmentService = AppointmentService();
  final _petService = PetService();
  final _storageService = StorageService();

  String selectedFilter = 'Upcoming';
  bool _loading = true;
  Clinic? _clinic;
  List<Appointment> _appointments = [];
  final Set<int> _petsWithRecords = {};

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final clinic = await _clinicService.getMyClinic();
      List<Appointment> list = [];
      if (clinic != null) {
        list = await _appointmentService.getClinicAppointments(clinic.id);
      }

      final petsWithDocs = <int>{};
      final completedPetIds = list
          .where((a) => a.status == 'Completed')
          .map((a) => a.petId)
          .toSet();
      for (final pid in completedPetIds) {
        final recs = await _petService.getPetRecords(
          pid,
          recordType: 'medical_record',
        );
        if (recs.isNotEmpty) petsWithDocs.add(pid);
      }

      if (!mounted) return;
      setState(() {
        _clinic = clinic;
        _appointments = list;
        _petsWithRecords
          ..clear()
          ..addAll(petsWithDocs);
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  List<Appointment> get filteredAppointments {
    if (selectedFilter == 'Upcoming') {
      return _appointments.where((a) => a.status == 'Accepted').toList();
    }
    return _appointments.where((a) => a.status == 'Completed').toList();
  }

  Future<void> _updateStatus(Appointment appointment, String status) async {
    try {
      await _appointmentService.updateAppointmentStatus(
        appointmentId: appointment.id,
        status: status,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            status == 'Completed'
                ? 'Appointment marked as completed.'
                : 'Appointment status updated.',
          ),
        ),
      );
      await _loadData();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not update status.')),
      );
    }
  }

  Future<void> _addVaccination(Appointment appointment) async {
    final vaccineController = TextEditingController();
    final notesController = TextEditingController();
    DateTime givenDate = DateTime.now();
    DateTime? dueDate;
    final formKey = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (dialogContext, setDialogState) => AlertDialog(
            title: const Text('Add Vaccination Record'),
            content: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Pet: ${appointment.petName ?? ''}',
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: vaccineController,
                      decoration: const InputDecoration(
                        labelText: 'Vaccine name',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) =>
                          value == null || value.trim().isEmpty
                              ? 'Enter vaccine name'
                              : null,
                    ),
                    const SizedBox(height: 12),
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
                              context: dialogContext,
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
                            'Next due: ${PetRecord.formatShortDate(dueDate)}',
                            style: const TextStyle(fontSize: 12),
                          ),
                        ),
                        TextButton(
                          onPressed: () async {
                            final picked = await showDatePicker(
                              context: dialogContext,
                              initialDate: DateTime.now()
                                  .add(const Duration(days: 365)),
                              firstDate: DateTime.now(),
                              lastDate: DateTime.now()
                                  .add(const Duration(days: 3650)),
                            );
                            if (picked != null) {
                              setDialogState(() => dueDate = picked);
                            }
                          },
                          child: const Text('Pick'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: notesController,
                      maxLines: 2,
                      decoration: const InputDecoration(
                        labelText: 'Notes (optional)',
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (!formKey.currentState!.validate()) return;
                  await _petService.addPetRecord(
                    petId: appointment.petId,
                    recordType: 'vaccination',
                    title: vaccineController.text.trim(),
                    notes: notesController.text.trim(),
                    clinicName: _clinic?.name,
                    recordDate: givenDate,
                    nextDueDate: dueDate,
                  );
                  if (!dialogContext.mounted) return;
                  Navigator.pop(dialogContext);
                  if (!mounted) return;
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Vaccination record added successfully.'),
                    ),
                  );
                },
                child: const Text('Save Record'),
              ),
            ],
          ),
        );
      },
    );

    vaccineController.dispose();
    notesController.dispose();
  }

  Future<void> _uploadMedicalRecord(Appointment appointment) async {
    final titleController = TextEditingController();
    DropzoneViewController? dropzoneController;

    Uint8List? selectedFileBytes;
    String? selectedFileName;
    String? selectedFileMime;
    int? selectedFileSize;
    String? errorMessage;
    bool isSaving = false;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            Future<void> handleFile(DropzoneFileInterface file) async {
              if (dropzoneController == null) return;
              try {
                final controller = dropzoneController!;
                final name = await controller.getFilename(file);
                final mime = await controller.getFileMIME(file);
                final size = await controller.getFileSize(file);
                final bytes = await controller.getFileData(file);
                final extension =
                    name.contains('.') ? name.split('.').last.toLowerCase() : '';

                if (!['pdf', 'jpg', 'jpeg', 'png'].contains(extension)) {
                  setDialogState(() {
                    selectedFileBytes = null;
                    selectedFileName = null;
                    selectedFileMime = null;
                    selectedFileSize = null;
                    errorMessage = 'Only PDF, JPG and PNG files are allowed.';
                  });
                  return;
                }

                setDialogState(() {
                  selectedFileBytes = bytes;
                  selectedFileName = name;
                  selectedFileMime = mime;
                  selectedFileSize = size;
                  errorMessage = null;
                });
              } catch (e) {
                setDialogState(() => errorMessage = 'Unable to read file: $e');
              }
            }

            Future<void> browseFiles() async {
              try {
                final file = await FilePicker.pickFile(
                  type: FileType.custom,
                  allowedExtensions: ['pdf', 'jpg', 'jpeg', 'png'],
                );
                if (file == null) return;

                final extension = file.extension?.toLowerCase() ?? '';
                if (!['pdf', 'jpg', 'jpeg', 'png'].contains(extension)) {
                  setDialogState(() {
                    errorMessage = 'Only PDF, JPG and PNG files are allowed.';
                  });
                  return;
                }

                final bytes = await file.readAsBytes();
                final size = bytes.length;
                final mime = extension == 'pdf'
                    ? 'application/pdf'
                    : (extension == 'png' ? 'image/png' : 'image/jpeg');

                setDialogState(() {
                  selectedFileBytes = bytes;
                  selectedFileName = file.name;
                  selectedFileMime = mime;
                  selectedFileSize = size;
                  errorMessage = null;
                });
              } catch (e) {
                setDialogState(
                  () => errorMessage = 'Unable to browse files: $e',
                );
              }
            }

            Future<void> saveRecord() async {
              if (titleController.text.trim().isEmpty) {
                setDialogState(
                  () => errorMessage = 'Please enter a report title.',
                );
                return;
              }
              if (selectedFileBytes == null) {
                setDialogState(
                  () => errorMessage = 'Please select a file first.',
                );
                return;
              }

              setDialogState(() {
                isSaving = true;
                errorMessage = null;
              });

              try {
                final fileName = selectedFileName!;
                final extension = fileName.contains('.')
                    ? fileName.split('.').last.toLowerCase()
                    : 'pdf';
                final mime = selectedFileMime ??
                    (extension == 'pdf'
                        ? 'application/pdf'
                        : 'image/$extension');

                final storagePath =
                    await _storageService.uploadPetMedicalDocument(
                  petId: appointment.petId,
                  bytes: selectedFileBytes!,
                  extension: extension,
                  mimeType: mime,
                );

                await _petService.addPetRecord(
                  petId: appointment.petId,
                  recordType: 'medical_record',
                  title: titleController.text.trim(),
                  clinicName: _clinic?.name,
                  fileName: fileName,
                  recordDate: DateTime.now(),
                  documentUrl: storagePath,
                );

                if (!dialogContext.mounted) return;
                Navigator.pop(dialogContext);
                if (!mounted) return;
                await _loadData();
                if (!mounted) return;
                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text('Medical record uploaded successfully.'),
                  ),
                );
              } catch (e) {
                setDialogState(() {
                  isSaving = false;
                  errorMessage = 'Upload failed: $e';
                });
              }
            }

            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: const Row(
                children: [
                  Icon(Icons.description_outlined, color: AppColors.button),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Add Medical Record',
                      style:
                          TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              content: SizedBox(
                width: 420,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Pet: ${appointment.petName ?? ''}',
                        style: const TextStyle(
                          color: AppColors.secondaryText,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Report Title',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: titleController,
                        decoration: InputDecoration(
                          hintText: 'e.g. Blood Test Report',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 14,
                          ),
                        ),
                      ),
                      const SizedBox(height: 22),
                      const Text(
                        'Upload Document',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 10),

                      if (kIsWeb)
                        Container(
                          height: 165,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: const Color(0xFFF7FAF7),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.button,
                              width: 1.5,
                            ),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Stack(
                              children: [
                                DropzoneView(
                                  operation: DragOperation.copy,
                                  cursor: CursorType.grab,
                                  onCreated: (controller) {
                                    dropzoneController = controller;
                                  },
                                  onDropFile: handleFile,
                                  onError: (_) {
                                    setDialogState(() {
                                      errorMessage =
                                          'Unable to read the dropped file.';
                                    });
                                  },
                                ),
                                const IgnorePointer(
                                  child: Center(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.cloud_upload_outlined,
                                          size: 42,
                                          color: AppColors.button,
                                        ),
                                        SizedBox(height: 10),
                                        Text(
                                          'Drag and drop your file here',
                                          style: TextStyle(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13,
                                          ),
                                        ),
                                        SizedBox(height: 5),
                                        Text(
                                          'PDF, JPG or PNG',
                                          style: TextStyle(
                                            color: AppColors.secondaryText,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: isSaving ? null : browseFiles,
                          icon: const Icon(Icons.folder_open_outlined),
                          label: const Text('Browse Files'),
                        ),
                      ),
                      const SizedBox(height: 14),

                      if (selectedFileName != null)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.green.withValues(alpha: 0.3),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.insert_drive_file_outlined,
                                color: Colors.green,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      selectedFileName!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      selectedFileSize! < 1048576
                                          ? '${(selectedFileSize! / 1024).toStringAsFixed(1)} KB'
                                          : '${(selectedFileSize! / 1048576).toStringAsFixed(2)} MB',
                                      style: const TextStyle(
                                        color: AppColors.secondaryText,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () {
                                  setDialogState(() {
                                    selectedFileBytes = null;
                                    selectedFileName = null;
                                    selectedFileMime = null;
                                    selectedFileSize = null;
                                    errorMessage = null;
                                  });
                                },
                                icon: const Icon(Icons.close, size: 18),
                              ),
                            ],
                          ),
                        ),

                      if (errorMessage != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          errorMessage!,
                          style: const TextStyle(color: Colors.red, fontSize: 12),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed:
                      isSaving ? null : () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton.icon(
                  onPressed: isSaving ? null : saveRecord,
                  icon: isSaving
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Icon(Icons.upload_outlined),
                  label: Text(isSaving ? 'Uploading...' : 'Upload Record'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    foregroundColor: AppColors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            );
          },
        );
      },
    );

    titleController.dispose();
  }

  Widget _appointmentCard(Appointment appointment) {
    final isCompleted = appointment.status == 'Completed';
    final hasMedicalRecord = _petsWithRecords.contains(appointment.petId);

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  appointment.petName ?? 'Pet',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? Colors.green.withValues(alpha: 0.12)
                      : Colors.orange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  appointment.status,
                  style: TextStyle(
                    color: isCompleted
                        ? Colors.green.shade700
                        : Colors.orange.shade800,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'Owner: ${appointment.ownerName ?? 'Pet Owner'}',
            style: const TextStyle(color: AppColors.secondaryText),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.calendar_today_outlined, size: 16),
              const SizedBox(width: 8),
              Text('${appointment.formattedDate} · ${appointment.formattedTime}'),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.medical_services_outlined, size: 16),
              const SizedBox(width: 8),
              Expanded(child: Text(appointment.reason)),
            ],
          ),
          const SizedBox(height: 16),
          if (!isCompleted)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _updateStatus(appointment, 'Completed'),
                icon: const Icon(Icons.check_circle_outline),
                label: const Text('Mark as completed'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.button,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          if (isCompleted) ...[
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => _addVaccination(appointment),
                icon: const Icon(Icons.vaccines_outlined),
                label: const Text('Add vaccination record'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.button,
                  side: const BorderSide(color: AppColors.button),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () => _uploadMedicalRecord(appointment),
                icon: Icon(
                  hasMedicalRecord
                      ? Icons.check_circle_outline
                      : Icons.upload_file_outlined,
                ),
                label: Text(
                  hasMedicalRecord
                      ? 'Upload another medical record'
                      : 'Add medical record',
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.button,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
            if (hasMedicalRecord) ...[
              const SizedBox(height: 10),
              const Row(
                children: [
                  Icon(
                    Icons.description_outlined,
                    size: 18,
                    color: Colors.green,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Medical record uploaded',
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appointments = filteredAppointments;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Manage Appointments'),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Manage your appointments',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(child: _filterButton('Upcoming')),
                const SizedBox(width: 12),
                Expanded(child: _filterButton('Completed')),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: _loading
                  ? const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.primary),
                    )
                  : appointments.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                selectedFilter == 'Upcoming'
                                    ? Icons.calendar_month_outlined
                                    : Icons.check_circle_outline,
                                size: 55,
                                color: Colors.grey.shade400,
                              ),
                              const SizedBox(height: 12),
                              Text(
                                selectedFilter == 'Upcoming'
                                    ? 'No upcoming appointments'
                                    : 'No completed appointments',
                                style: const TextStyle(
                                  color: AppColors.secondaryText,
                                  fontSize: 15,
                                ),
                              ),
                            ],
                          ),
                        )
                      : RefreshIndicator(
                          color: AppColors.primary,
                          onRefresh: _loadData,
                          child: ListView.builder(
                            itemCount: appointments.length,
                            itemBuilder: (context, index) =>
                                _appointmentCard(appointments[index]),
                          ),
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterButton(String filter) {
    final isSelected = selectedFilter == filter;
    return ElevatedButton(
      onPressed: () => setState(() => selectedFilter = filter),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? AppColors.button : AppColors.white,
        foregroundColor: isSelected ? AppColors.white : AppColors.primary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 13),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected ? AppColors.button : AppColors.border,
          ),
        ),
      ),
      child: Text(filter),
    );
  }
}
