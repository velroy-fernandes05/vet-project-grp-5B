import 'package:material_ui/material_ui.dart';
import '../../core/app_colors.dart';
import 'lost_found_report_screen.dart';

class ReportSubmittedScreen extends StatelessWidget {
  final String reportId;
  const ReportSubmittedScreen({super.key, this.reportId = 'PC-2026-0148'});

  Widget _infoCard(Widget child) => Container(
    width: double.infinity, padding: const EdgeInsets.all(14),
    margin: const EdgeInsets.only(bottom: 11),
    decoration: BoxDecoration(color: AppColors.white,
      borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
    child: child,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary, elevation: 0, title: const Text('PawCare')),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Report submitted!', style: TextStyle(
          color: AppColors.primary, fontSize: 25, fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        const Text('Thank you for helping the pet community.',
          style: TextStyle(color: AppColors.secondaryText, fontSize: 12)),
        const SizedBox(height: 18),
        _infoCard(const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Your lost / found report is now submitted.',
            style: TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w700)),
          SizedBox(height: 6),
          Text('Our team will review the details.',
            style: TextStyle(color: AppColors.secondaryText, fontSize: 11)),
        ])),
        _infoCard(const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('1. Your report is reviewed.', style: TextStyle(color: AppColors.primary, fontSize: 12)),
          SizedBox(height: 7),
          Text('2. It appears in the community feed.', style: TextStyle(color: AppColors.secondaryText, fontSize: 11)),
          SizedBox(height: 5),
          Text('3. Interested users can contact you.', style: TextStyle(color: AppColors.secondaryText, fontSize: 11)),
        ])),
        _infoCard(Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('REPORT ID  ·  $reportId', style: const TextStyle(
            color: AppColors.primary, fontSize: 12, fontWeight: FontWeight.w700)),
          const SizedBox(height: 6),
          const Text('Status  ·  Pending review',
            style: TextStyle(color: AppColors.secondaryText, fontSize: 11)),
        ])),
        const SizedBox(height: 8),
        SizedBox(height: 48, child: ElevatedButton(
          onPressed: () => Navigator.pushReplacement(context,
            MaterialPageRoute(builder: (_) => const LostFoundReportScreen())),
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.button,
            foregroundColor: AppColors.white, elevation: 0),
          child: const Text('View My Reports'),
        )),
      ])),
    );
  }
}
