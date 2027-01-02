import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/clinic.dart';
import '../../services/auth_service.dart';
import '../../services/clinic_service.dart';
import '../auth/sign_in_screen.dart';
import 'edit_clinic_profile_screen.dart';

class ClinicProfileScreen extends StatefulWidget {
  final ValueListenable<int>? refreshTick;
  final VoidCallback? onDataChanged;

  const ClinicProfileScreen({
    super.key,
    this.refreshTick,
    this.onDataChanged,
  });

  @override
  State<ClinicProfileScreen> createState() => _ClinicProfileScreenState();
}

class _ClinicProfileScreenState extends State<ClinicProfileScreen> {
  final _clinicService = ClinicService();
  final _authService = AuthService();

  bool _loading = true;
  Clinic? _clinic;
  List<ClinicHour> _hours = [];

  @override
  void initState() {
    super.initState();
    widget.refreshTick?.addListener(_loadProfile);
    _loadProfile();
  }

  @override
  void dispose() {
    widget.refreshTick?.removeListener(_loadProfile);
    super.dispose();
  }

  Future<void> _loadProfile() async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final clinic = await _clinicService.getMyClinic();
      List<ClinicHour> hours = [];
      if (clinic != null) {
        hours = await _clinicService.getClinicHours(clinic.id);
      }
      if (!mounted) return;
      setState(() {
        _clinic = clinic;
        _hours = hours;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  String _hoursSummary() {
    final openDays = _hours.where((h) => h.isOpen).toList();
    if (openDays.isEmpty) return 'Closed';
    return '${openDays.length} days open · ${openDays.first.openTime.format(context)} – ${openDays.first.closeTime.format(context)}';
  }

  Widget _infoCard({required String title, required Widget content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE7EAE5)),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF26352D),
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          content,
        ],
      ),
    );
  }

  Widget _description(String value) {
    return Text(
      value,
      style: const TextStyle(color: Color(0xFF89948D), fontSize: 11),
    );
  }

  Future<void> _signOut() async {
    await _authService.signOut();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const SignInScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final clinic = _clinic;
    final coverPhoto =
        clinic != null && clinic.photoUrls.isNotEmpty ? clinic.photoUrls.first : null;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: AppColors.primary),
              )
            : RefreshIndicator(
                color: AppColors.primary,
                onRefresh: _loadProfile,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(24, 12, 24, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PUBLIC LISTING',
                        style: TextStyle(
                          color: Color(0xFF367A5B),
                          fontSize: 9,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Clinic profile',
                        style: TextStyle(
                          color: Color(0xFF26352D),
                          fontSize: 23,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      _description('Preview how pet owners see your clinic.'),
                      const SizedBox(height: 12),

                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Container(
                          width: double.infinity,
                          height: 130,
                          color: const Color(0xFF24543F),
                          child: coverPhoto != null
                              ? Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    Image.network(
                                      coverPhoto,
                                      fit: BoxFit.cover,
                                      errorBuilder: (_, _, _) =>
                                          const SizedBox(),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      alignment: Alignment.topLeft,
                                      color: Colors.black26,
                                      child: Text(
                                        (clinic?.name ?? 'CLINIC').toUpperCase(),
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: Text(
                                    (clinic?.name ?? 'CLINIC').toUpperCase(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 9),

                      _infoCard(
                        title: clinic?.name ?? 'Clinic',
                        content: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Veterinary care · ${clinic?.address ?? 'Location not set'}',
                              style: const TextStyle(
                                color: Color(0xFF89948D),
                                fontSize: 11,
                              ),
                            ),
                            const SizedBox(height: 3),
                            const Text(
                              'LISTED ON PAWCARE',
                              style: TextStyle(
                                color: Color(0xFF367A5B),
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 9),

                      _infoCard(
                        title: 'About',
                        content: _description(
                          clinic?.about?.isNotEmpty == true
                              ? clinic!.about!
                              : 'No description yet.',
                        ),
                      ),
                      const SizedBox(height: 9),

                      _infoCard(
                        title: 'Contact',
                        content: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _description(
                              'Phone · ${clinic?.phone ?? 'Not set'}',
                            ),
                            const SizedBox(height: 4),
                            _description(
                              'Email · ${clinic?.email ?? 'Not set'}',
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 9),

                      _infoCard(
                        title: 'Location',
                        content: _description(clinic?.address ?? 'Not set'),
                      ),
                      const SizedBox(height: 9),

                      _infoCard(
                        title: 'Opening hours',
                        content: _description(_hoursSummary()),
                      ),
                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        height: 46,
                        child: ElevatedButton(
                          onPressed: () async {
                            final saved = await Navigator.push<bool>(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const BusinessProfileScreen(),
                              ),
                            );
                            if (saved == true) {
                              widget.onDataChanged?.call();
                              await _loadProfile();
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF367A5B),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Edit Clinic profile',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        height: 42,
                        child: OutlinedButton(
                          onPressed: _signOut,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.primary,
                            side: const BorderSide(color: AppColors.border),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text(
                            'Sign out',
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
      ),
    );
  }
}
