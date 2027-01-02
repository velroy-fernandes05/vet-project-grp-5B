import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../services/auth_service.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() =>
      _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState
    extends State<NotificationSettingsScreen> {
  final _authService = AuthService();

  bool _loading = true;
  bool _saving = false;
  bool appointmentReminders = true;
  bool lostFoundUpdates = true;
  bool vaccinationReminders = true;
  bool pushNotifications = true;
  bool emailNotifications = true;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    try {
      final profile = await _authService.getCurrentProfile();
      if (!mounted) return;
      if (profile != null) {
        final p = profile.notificationPreferences;
        appointmentReminders = p['appointment_reminders'] ?? true;
        lostFoundUpdates = p['lost_found_updates'] ?? true;
        vaccinationReminders = p['vaccination_reminders'] ?? true;
        pushNotifications = p['push_notifications'] ?? true;
        emailNotifications = p['email_notifications'] ?? true;
      }
      setState(() => _loading = false);
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _savePrefs() async {
    setState(() => _saving = true);
    try {
      await _authService.updateNotificationPreferences({
        'appointment_reminders': appointmentReminders,
        'lost_found_updates': lostFoundUpdates,
        'vaccination_reminders': vaccinationReminders,
        'push_notifications': pushNotifications,
        'email_notifications': emailNotifications,
      });
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Notification preferences saved!')),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not save preferences.')),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  Widget _setting(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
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
              ],
            ),
          ),
          Switch(
            value: value,
            activeThumbColor: AppColors.button,
            onChanged: onChanged,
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
        title: const Text('Notifications'),
      ),
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  const Text(
                    'Choose which updates you want to receive.',
                    style: TextStyle(
                      color: AppColors.secondaryText,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 17),
                  _setting(
                    'Appointment reminders',
                    'Booking confirmations and changes from your vet',
                    appointmentReminders,
                    (v) => setState(() => appointmentReminders = v),
                  ),
                  _setting(
                    'Updates on lost & found reports',
                    'Replies to your reports',
                    lostFoundUpdates,
                    (v) => setState(() => lostFoundUpdates = v),
                  ),
                  _setting(
                    'Vaccination due reminders',
                    'Pet care reminders',
                    vaccinationReminders,
                    (v) => setState(() => vaccinationReminders = v),
                  ),
                  _setting(
                    'Push notifications',
                    'Receive notifications on your device',
                    pushNotifications,
                    (v) => setState(() => pushNotifications = v),
                  ),
                  _setting(
                    'Email notifications',
                    'Receive updates by email',
                    emailNotifications,
                    (v) => setState(() => emailNotifications = v),
                  ),
                  const SizedBox(height: 7),
                  SizedBox(
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _saving ? null : _savePrefs,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.button,
                        foregroundColor: AppColors.white,
                        elevation: 0,
                      ),
                      child: Text(
                        _saving ? 'Saving...' : 'Save Preferences',
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
