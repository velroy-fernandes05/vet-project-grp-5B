import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../../models/clinic.dart';
import '../appointments/book_appointment_screen.dart';

class NearbyServiceDetailsScreen extends StatelessWidget {
  final Clinic? clinic;
  final String name;
  final String category;
  final String distance;
  final String location;
  final String hours;
  final String phone;

  const NearbyServiceDetailsScreen({
    super.key,
    this.clinic,
    this.name = 'Greenwood Animal Clinic',
    this.category = 'Veterinary clinic',
    this.distance = 'Nearby',
    this.location = 'Margao, Goa',
    this.hours = 'Mon–Sat · 9:00 AM – 6:00 PM',
    this.phone = '+91 832 271 4567',
  });

  Widget _detail(String title, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.secondaryText,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final displayName = clinic?.name ?? name;
    final displayCategory = clinic?.category ?? category;
    final displayLocation =
        (clinic?.address?.isNotEmpty == true) ? clinic!.address! : location;
    final displayPhone =
        (clinic?.phone?.isNotEmpty == true) ? clinic!.phone! : phone;
    final displayAbout = (clinic?.about?.isNotEmpty == true)
        ? clinic!.about!
        : 'General consultation\nVaccination\nRoutine health check-up';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        elevation: 0,
        title: const Text('Service details'),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            if (clinic != null && clinic!.photoUrls.isNotEmpty) ...[
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.network(
                  clinic!.photoUrls.first,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const SizedBox(),
                ),
              ),
              const SizedBox(height: 14),
            ],
            Text(
              displayName.toUpperCase(),
              style: const TextStyle(
                color: AppColors.primary,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 7),
            Text(
              '$displayCategory  ·  $distance',
              style: const TextStyle(
                color: AppColors.secondaryText,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 16),
            _detail('LOCATION', displayLocation),
            _detail('OPENING HOURS', hours),
            _detail('SERVICES & ABOUT', displayAbout),
            _detail('PHONE', displayPhone),
            const SizedBox(height: 5),
            if (displayCategory == 'Vets' || clinic == null)
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BookAppointmentScreen(
                        preselectedClinicId: clinic?.id,
                      ),
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.button,
                    foregroundColor: AppColors.white,
                    elevation: 0,
                  ),
                  child: const Text('Book Vet Appointment'),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
