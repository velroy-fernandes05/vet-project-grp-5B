import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import '../appointments/book_appointment_screen.dart';

class NearbyServiceDetailsScreen extends StatelessWidget {
  final String name;
  final String category;
  final String distance;
  final String location;
  final String hours;
  final String phone;

  const NearbyServiceDetailsScreen({
    super.key,
    this.name = 'Green Paws Veterinary Clinic',
    this.category = 'Veterinary clinic',
    this.distance = '1.2 km away',
    this.location = 'Navelim, Margao, Goa',
    this.hours = 'Open today  ·  9:00 AM – 7:00 PM',
    this.phone = '+91 9XXXX XXXXX',
  });

  Widget _detail(String title, String value) {
    return Container(
      width: double.infinity, padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(color: AppColors.white,
        borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text(value, style: const TextStyle(color: AppColors.secondaryText, fontSize: 11)),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary, elevation: 0, title: const Text('Service details')),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
        Text(name.toUpperCase(), style: const TextStyle(
          color: AppColors.primary, fontSize: 17, fontWeight: FontWeight.w800)),
        const SizedBox(height: 7),
        Text('$category  ·  $distance', style: const TextStyle(color: AppColors.secondaryText, fontSize: 12)),
        const SizedBox(height: 16),
        _detail('LOCATION', location),
        _detail('OPENING HOURS', hours),
        _detail('SERVICES', 'General consultation\\nVaccination\\nRoutine health check-up'),
        _detail('PHONE', phone),
        const SizedBox(height: 5),
        SizedBox(height: 48, child: ElevatedButton(
          onPressed: () => Navigator.push(context,
            MaterialPageRoute(builder: (_) => const BookAppointmentScreen())),
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.button,
            foregroundColor: AppColors.white, elevation: 0),
          child: const Text('Book Vet Appointment'),
        )),
      ])),
    );
  }
}
