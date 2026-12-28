
import 'dart:convert';
import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_dropzone/flutter_dropzone.dart';

import '../../core/app_colors.dart';
import 'clinic_appointment_store.dart';

class ClinicAppointmentsScreen extends StatefulWidget {
  const ClinicAppointmentsScreen({super.key});

  @override
  State<ClinicAppointmentsScreen> createState() =>
      _ClinicAppointmentsScreenState();
}

class _ClinicAppointmentsScreenState
    extends State<ClinicAppointmentsScreen> {
  String selectedFilter = 'Upcoming';

  List<Map<String, String>> get filteredAppointments {
    if (selectedFilter == 'Upcoming') {
      return ClinicAppointmentStore.appointments
          .where((appointment) =>
              appointment['status'] == 'Accepted')
          .toList();
    }

    return ClinicAppointmentStore.appointments
        .where((appointment) =>
            appointment['status'] == 'Completed')
        .toList();
  }

  void _updateStatus(
    Map<String, String> appointment,
    String status,
  ) {
    setState(() {
      appointment['status'] = status;
    });

    ClinicAppointmentStore.notifyChanged();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          status == 'Completed'
              ? 'Appointment marked as completed.'
              : 'Appointment status updated.',
        ),
      ),
    );
  }

  // ADD VACCINATION RECORD
  Future<void> _addVaccination(
    Map<String, String> appointment,
  ) async {
    final vaccineController = TextEditingController();
    final dateController = TextEditingController();
    final dueDateController = TextEditingController();
    final notesController = TextEditingController();

    final formKey = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Add Vaccination Record'),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Pet: ${appointment['pet'] ?? ''}',
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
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

                  TextFormField(
                    controller: dateController,
                    decoration: const InputDecoration(
                      labelText: 'Date administered',
                      hintText: 'DD/MM/YYYY',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) =>
                        value == null || value.trim().isEmpty
                            ? 'Enter administered date'
                            : null,
                  ),

                  const SizedBox(height: 12),

                  TextFormField(
                    controller: dueDateController,
                    decoration: const InputDecoration(
                      labelText: 'Next due date',
                      hintText: 'DD/MM/YYYY',
                      border: OutlineInputBorder(),
                    ),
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
              onPressed: () {
                if (!formKey.currentState!.validate()) return;

                ClinicAppointmentStore.vaccinationRecords.add({
                  'pet': appointment['pet'] ?? '',
                  'owner': appointment['owner'] ?? '',
                  'vaccine': vaccineController.text.trim(),
                  'date': dateController.text.trim(),
                  'dueDate': dueDateController.text.trim(),
                  'notes': notesController.text.trim(),
                });

                ClinicAppointmentStore.notifyChanged();

                Navigator.pop(dialogContext);

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Vaccination record added successfully.',
                    ),
                  ),
                );
              },
              child: const Text('Save Record'),
            ),
          ],
        );
      },
    );

    vaccineController.dispose();
    dateController.dispose();
    dueDateController.dispose();
    notesController.dispose();
  }

  // ADD MEDICAL RECORD
  Future<void> _uploadMedicalRecord(
    Map<String, String> appointment,
  ) async {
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

            // HANDLE DRAGGED FILE
            Future<void> handleFile(
              DropzoneFileInterface file,
            ) async {
              if (dropzoneController == null) return;

              try {
                final controller = dropzoneController!;

                final name = await controller.getFilename(file);
                final mime = await controller.getFileMIME(file);
                final size = await controller.getFileSize(file);
                final bytes = await controller.getFileData(file);

                final extension = name.contains('.')
                    ? name.split('.').last.toLowerCase()
                    : '';

                if (!['pdf', 'jpg', 'jpeg', 'png']
                    .contains(extension)) {
                  setDialogState(() {
                    selectedFileBytes = null;
                    selectedFileName = null;
                    selectedFileMime = null;
                    selectedFileSize = null;
                    errorMessage =
                        'Only PDF, JPG and PNG files are allowed.';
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
                setDialogState(() {
                  errorMessage = 'Unable to read file: $e';
                });
              }
            }

            // BROWSE FILES
            Future<void> browseFiles() async {
              try {
                final file = await FilePicker.pickFile(
                  type: FileType.custom,
                  allowedExtensions: [
                    'pdf',
                    'jpg',
                    'jpeg',
                    'png',
                  ],
                );

                if (file == null) return;

                final extension =
                    file.extension?.toLowerCase() ?? '';

                if (!['pdf', 'jpg', 'jpeg', 'png']
                    .contains(extension)) {
                  setDialogState(() {
                    errorMessage =
                        'Only PDF, JPG and PNG files are allowed.';
                  });
                  return;
                }

                final bytes = await file.readAsBytes();

                final size = file.lengthSync() ??
                    await file.length() ??
                    bytes.length;

                setDialogState(() {
                  selectedFileBytes = bytes;
                  selectedFileName = file.name;
                  selectedFileMime = extension;
                  selectedFileSize = size;
                  errorMessage = null;
                });
              } catch (e) {
                setDialogState(() {
                  errorMessage = 'Unable to browse files: $e';
                });
              }
            }

            // SAVE MEDICAL RECORD
            Future<void> saveRecord() async {
              if (titleController.text.trim().isEmpty) {
                setDialogState(() {
                  errorMessage = 'Please enter a report title.';
                });
                return;
              }

              if (selectedFileBytes == null) {
                setDialogState(() {
                  errorMessage = 'Please select a file first.';
                });
                return;
              }

              setDialogState(() {
                isSaving = true;
                errorMessage = null;
              });

              try {
                final fileName = selectedFileName!;
                final extension = fileName.split('.').last;

                ClinicAppointmentStore.medicalRecords.add({
                  'title': titleController.text.trim(),
                  'pet': appointment['pet'] ?? '',
                  'owner': appointment['owner'] ?? '',
                  'appointmentTime': appointment['time'] ?? '',
                  'fileName': fileName,
                  'extension': extension,
                  'mimeType': selectedFileMime ?? '',
                  'fileSize': selectedFileSize.toString(),
                  'fileData': base64Encode(selectedFileBytes!),
                  'uploadedAt': DateTime.now().toIso8601String(),
                });

                ClinicAppointmentStore.notifyChanged();

                if (!mounted) return;

                Navigator.pop(dialogContext);

                setState(() {});

                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Medical record uploaded successfully.',
                    ),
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

              title: Row(
                children: [
                  Icon(
                    Icons.description_outlined,
                    color: AppColors.button,
                  ),
                  const SizedBox(width: 10),
                  const Expanded(
                    child: Text(
                      'Add Medical Record',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                      ),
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
                        'Pet: ${appointment['pet'] ?? ''}',
                        style: TextStyle(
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
                          contentPadding:
                              const EdgeInsets.symmetric(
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

                      // DRAG AND DROP AREA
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
                                onDropFile: (file) {
                                  handleFile(file);
                                },
                                onError: (error) {
                                  setDialogState(() {
                                    errorMessage =
                                        'Unable to read the dropped file.';
                                  });
                                },
                              ),

                              IgnorePointer(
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

                                      const SizedBox(height: 10),

                                      const Text(
                                        'Drag and drop your file here',
                                        style: TextStyle(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      ),

                                      const SizedBox(height: 5),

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

                      // BROWSE FILES BUTTON
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton.icon(
                          onPressed: isSaving ? null : browseFiles,
                          icon: const Icon(
                            Icons.folder_open_outlined,
                          ),
                          label: const Text('Browse Files'),
                        ),
                      ),

                      const SizedBox(height: 14),

                      // SELECTED FILE INFORMATION
                      if (selectedFileName != null)
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.green.withValues(
                              alpha: 0.08,
                            ),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: Colors.green.withValues(
                                alpha: 0.3,
                              ),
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
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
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
                                      style: TextStyle(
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
                                icon: const Icon(
                                  Icons.close,
                                  size: 18,
                                ),
                              ),
                            ],
                          ),
                        ),

                      if (errorMessage != null) ...[
                        const SizedBox(height: 12),
                        Text(
                          errorMessage!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),

              actions: [
                TextButton(
                  onPressed: isSaving
                      ? null
                      : () => Navigator.pop(dialogContext),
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
                  label: Text(
                    isSaving ? 'Uploading...' : 'Upload Record',
                  ),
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

  // CHECK MEDICAL RECORD
  bool _hasMedicalRecord(
    Map<String, String> appointment,
  ) {
    return ClinicAppointmentStore.medicalRecords.any((record) {
      return record['pet'] == appointment['pet'] &&
          record['owner'] == appointment['owner'] &&
          record['appointmentTime'] == appointment['time'];
    });
  }

  // APPOINTMENT CARD
  Widget _appointmentCard(
    Map<String, String> appointment,
  ) {
    final isCompleted =
        appointment['status'] == 'Completed';

    final hasMedicalRecord =
        _hasMedicalRecord(appointment);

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
                  appointment['pet'] ?? '',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: isCompleted
                      ? Colors.green.withValues(alpha: 0.12)
                      : Colors.orange.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  appointment['status'] ?? '',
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
            'Owner: ${appointment['owner'] ?? ''}',
            style: TextStyle(
              color: AppColors.secondaryText,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(
                Icons.calendar_today_outlined,
                size: 16,
              ),
              const SizedBox(width: 8),
              Text(appointment['time'] ?? ''),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(
                Icons.medical_services_outlined,
                size: 16,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  appointment['reason'] ?? '',
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          if (!isCompleted)
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  _updateStatus(
                    appointment,
                    'Completed',
                  );
                },
                icon: const Icon(
                  Icons.check_circle_outline,
                ),
                label: const Text('Mark as completed'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.button,
                  foregroundColor: AppColors.white,
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                ),
              ),
            ),

          if (isCompleted) ...[
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () =>
                    _addVaccination(appointment),
                icon: const Icon(
                  Icons.vaccines_outlined,
                ),
                label: const Text(
                  'Add vaccination record',
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.button,
                  side: BorderSide(
                    color: AppColors.button,
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () =>
                    _uploadMedicalRecord(appointment),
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
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                  ),
                ),
              ),
            ),

            if (hasMedicalRecord) ...[
              const SizedBox(height: 10),
              Row(
                children: [
                  const Icon(
                    Icons.description_outlined,
                    size: 18,
                    color: Colors.green,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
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
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: _filterButton('Upcoming'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _filterButton('Completed'),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Expanded(
              child: appointments.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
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
                            style: TextStyle(
                              color: AppColors.secondaryText,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      itemCount: appointments.length,
                      itemBuilder: (context, index) {
                        return _appointmentCard(
                          appointments[index],
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // FILTER BUTTON
  Widget _filterButton(String filter) {
    final isSelected = selectedFilter == filter;

    return ElevatedButton(
      onPressed: () {
        setState(() {
          selectedFilter = filter;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected
            ? AppColors.button
            : AppColors.white,
        foregroundColor: isSelected
            ? AppColors.white
            : AppColors.primary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(
          vertical: 13,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(
            color: isSelected
                ? AppColors.button
                : AppColors.border,
          ),
        ),
      ),
      child: Text(filter),
    );
  }
}
