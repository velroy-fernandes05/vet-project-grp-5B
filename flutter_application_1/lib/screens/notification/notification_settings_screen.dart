import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  bool appointmentReminders = true;
  bool lostFoundUpdates = true;
  bool vaccinationReminders = true;
  bool pushNotifications = true;
  bool emailNotifications = true;

  Widget _setting(String title, String subtitle, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: AppColors.white,
        borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: Row(children: [
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 5),
          Text(subtitle, style: const TextStyle(color: AppColors.secondaryText, fontSize: 11)),
        ])),
        Switch(value: value, activeThumbColor: AppColors.button, onChanged: onChanged),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary, elevation: 0, title: const Text('Notifications')),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Choose which updates you want to receive.',
          style: TextStyle(color: AppColors.secondaryText, fontSize: 12)),
        const SizedBox(height: 17),
        _setting('Appointment reminders', 'Booking confirmations and changes from your vet',
          appointmentReminders, (v) => setState(() => appointmentReminders = v)),
        _setting('Updates on lost & found reports', 'Replies to your reports',
          lostFoundUpdates, (v) => setState(() => lostFoundUpdates = v)),
        _setting('Vaccination due reminders', 'Pet care reminders',
          vaccinationReminders, (v) => setState(() => vaccinationReminders = v)),
        _setting('Push notifications', 'Receive notifications on your device',
          pushNotifications, (v) => setState(() => pushNotifications = v)),
        _setting('Email notifications', 'Receive updates by email',
          emailNotifications, (v) => setState(() => emailNotifications = v)),
        const SizedBox(height: 7),
        SizedBox(height: 48, child: ElevatedButton(
          onPressed: () => ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Notification preferences saved for this session.'))),
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.button,
            foregroundColor: AppColors.white, elevation: 0),
          child: const Text('Save Preferences'),
        )),
      ])),
    );
  }
}
