import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/app_profile.dart';
import '../../models/appointment.dart';
import '../../models/pet.dart';
import '../../services/appointment_service.dart';
import '../../services/auth_service.dart';
import '../../services/pet_service.dart';
import '../../widgets/owner_bottom_navigation.dart';
import '../appointments/appointment_confirmation_screen.dart';
import '../appointments/book_appointment_screen.dart';
import '../community/lost_found_report_screen.dart';
import '../explore/care_near_you_screen.dart';
import '../pets/add_pet_screen.dart';
import '../pets/pet_profile_screen.dart';

class HomeDashboardScreen extends StatefulWidget {
  const HomeDashboardScreen({super.key});

  @override
  State<HomeDashboardScreen> createState() => _HomeDashboardScreenState();
}

class _HomeDashboardScreenState extends State<HomeDashboardScreen> {
  final _authService = AuthService();
  final _petService = PetService();
  final _appointmentService = AppointmentService();

  bool _loading = true;
  AppProfile? _profile;
  Pet? _primaryPet;
  PetRecord? _nextVaccine;
  Appointment? _upcomingAppointment;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    if (!mounted) return;
    setState(() => _loading = true);
    try {
      final results = await Future.wait([
        _authService.getCurrentProfile(),
        _petService.getMyPets(),
        _appointmentService.getNextOwnerAppointment(),
      ]);

      final profile = results[0] as AppProfile?;
      final pets = results[1] as List<Pet>;
      final nextAppt = results[2] as Appointment?;

      PetRecord? nextVaccine;
      if (pets.isNotEmpty) {
        final records = await _petService.getPetRecords(
          pets.first.id,
          recordType: 'vaccination',
        );
        final withDue = records.where((r) => r.nextDueDate != null).toList()
          ..sort((a, b) => a.nextDueDate!.compareTo(b.nextDueDate!));
        if (withDue.isNotEmpty) {
          nextVaccine = withDue.first;
        }
      }

      if (!mounted) return;
      setState(() {
        _profile = profile;
        _primaryPet = pets.isNotEmpty ? pets.first : null;
        _nextVaccine = nextVaccine;
        _upcomingAppointment = nextAppt;
        _loading = false;
      });
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _openScreen(Widget screen) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
    _loadDashboard();
  }

  String _vaccineFooterText() {
    if (_nextVaccine?.nextDueDate == null) return 'NO VACCINE DUE SOON';
    final days = _nextVaccine!.nextDueDate!.difference(DateTime.now()).inDays;
    if (days < 0) return 'VACCINE OVERDUE';
    if (days == 0) return 'NEXT VACCINE · DUE TODAY';
    return 'NEXT VACCINE · DUE IN $days DAYS';
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w700,
        color: Color(0xFF26352D),
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required String subtitle,
    String? footer,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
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
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF26352D),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF89948D),
              ),
            ),
            if (footer != null) ...[
              const SizedBox(height: 7),
              Text(
                footer,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF367A5B),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final firstName = (_profile?.fullName ?? 'there').split(' ').first;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          color: AppColors.primary,
          onRefresh: _loadDashboard,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(24, 20, 24, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good morning, $firstName 👋',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF26352D),
                  ),
                ),
                const SizedBox(height: 3),
                const Text(
                  "Here's what's happening with your pets today.",
                  style: TextStyle(
                    fontSize: 11,
                    color: Color(0xFF89948D),
                  ),
                ),
                const SizedBox(height: 18),

                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 20),
                    child: Center(
                      child: CircularProgressIndicator(color: AppColors.primary),
                    ),
                  )
                else if (_primaryPet != null)
                  _infoCard(
                    title:
                        '${_primaryPet!.name} · ${_primaryPet!.breed.isNotEmpty ? _primaryPet!.breed : _primaryPet!.species}',
                    subtitle:
                        '${_primaryPet!.displayAge} · ${_primaryPet!.healthStatus}',
                    footer: _vaccineFooterText(),
                    onTap: () => _openScreen(
                      PetProfileScreen(pet: _primaryPet!),
                    ),
                  )
                else
                  _infoCard(
                    title: 'Add your first pet',
                    subtitle:
                        'Create a pet profile to track vaccines and appointments.',
                    footer: 'TAP TO ADD PET',
                    onTap: () => _openScreen(const AddPetScreen()),
                  ),

                const SizedBox(height: 20),
                _sectionTitle('QUICK ACTIONS'),
                const SizedBox(height: 10),

                _infoCard(
                  title: 'Book a vet',
                  subtitle: 'Choose a clinic and time',
                  onTap: () => _openScreen(const BookAppointmentScreen()),
                ),
                const SizedBox(height: 9),

                _infoCard(
                  title: 'Care near you',
                  subtitle: 'Find nearby pet services',
                  onTap: () => _openScreen(const CareNearYouScreen()),
                ),
                const SizedBox(height: 9),

                _infoCard(
                  title: 'Lost or found',
                  subtitle: 'Create a community report',
                  onTap: () => _openScreen(const LostFoundReportScreen()),
                ),
                const SizedBox(height: 18),

                if (_upcomingAppointment != null)
                  _infoCard(
                    title: 'Upcoming appointment',
                    subtitle:
                        '${_upcomingAppointment!.clinicName ?? 'Vet Clinic'} · ${_upcomingAppointment!.formattedDate}, ${_upcomingAppointment!.formattedTime}',
                    footer: _upcomingAppointment!.status.toUpperCase(),
                    onTap: () => _openScreen(
                      AppointmentConfirmationScreen(
                        appointment: _upcomingAppointment!,
                      ),
                    ),
                  )
                else
                  _infoCard(
                    title: 'No upcoming appointments',
                    subtitle: 'Schedule a check-up with a clinic near you.',
                    footer: 'BOOK NOW',
                    onTap: () => _openScreen(const BookAppointmentScreen()),
                  ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: const OwnerBottomNavigation(currentIndex: 0),
    );
  }
}
