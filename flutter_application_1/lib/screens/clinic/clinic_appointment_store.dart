import 'package:flutter/foundation.dart';

class ClinicAppointmentStore {
  static final DateTime _today = DateTime.now();
  static final List<Map<String, dynamic>> medicalRecords = [];

  static final List<Map<String, String>> appointments = [
    {
      'pet': 'Milo',
      'owner': 'Alex Morgan',
      'time': 'Today · 10:30 AM',
      'reason': 'General check-up',
      'status': 'Pending',
      'dateTime': DateTime(
        _today.year,
        _today.month,
        _today.day,
        10,
        30,
      ).toIso8601String(),
    },
    {
      'pet': 'Luna',
      'owner': "Sarah D'Souza",
      'time': 'Today · 12:00 PM',
      'reason': 'Vaccination',
      'status': 'Pending',
      'dateTime': DateTime(
        _today.year,
        _today.month,
        _today.day,
        12,
        0,
      ).toIso8601String(),
    },
    {
      'pet': 'Bruno',
      'owner': 'Rohan Naik',
      'time': 'Tomorrow · 09:00 AM',
      'reason': 'Skin concern',
      'status': 'Pending',
      'dateTime': DateTime(
        _today.year,
        _today.month,
        _today.day + 1,
        9,
        0,
      ).toIso8601String(),
    },
  ];

  static final List<Map<String, String>> vaccinationRecords = [];

  // Notifies other clinic screens when appointment data changes.
  static final ValueNotifier<int> revision = ValueNotifier<int>(0);

  static void notifyChanged() {
    revision.value++;
  }

  // Counts today's appointments, excluding declined appointments.
  static int get todayAppointmentsCount {
    final now = DateTime.now();

    return appointments.where((appointment) {
      final status = appointment['status'];

      // Exclude completed and declined appointments.
      if (status == 'Completed' || status == 'Declined') {
        return false;
      }

      final dateTime = DateTime.tryParse(
        appointment['dateTime'] ?? '',
      );

      if (dateTime == null) return false;

      return dateTime.year == now.year &&
          dateTime.month == now.month &&
          dateTime.day == now.day;
    }).length;
  }

  // Counts appointments waiting for the clinic's response.
  static int get pendingAppointmentsCount {
    return appointments.where((appointment) {
      return appointment['status'] == 'Pending';
    }).length;
  }

  // Finds the earliest upcoming appointment accepted by the clinic.
  static Map<String, String>? get nextAcceptedAppointment {
    final now = DateTime.now();

    final acceptedAppointments = appointments.where((appointment) {
      if (appointment['status'] != 'Accepted') {
        return false;
      }

      final dateTime = DateTime.tryParse(
        appointment['dateTime'] ?? '',
      );

      return dateTime != null && dateTime.isAfter(now);
    }).toList();

    if (acceptedAppointments.isEmpty) {
      return null;
    }

    acceptedAppointments.sort((a, b) {
      final dateA = DateTime.parse(a['dateTime']!);
      final dateB = DateTime.parse(b['dateTime']!);

      return dateA.compareTo(dateB);
    });

    return acceptedAppointments.first;
  }
}