import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import '../../core/app_colors.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  Widget _supportCard(String title, String subtitle, IconData icon) {
    return Container(
      width: double.infinity, padding: const EdgeInsets.all(14),
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(color: AppColors.white,
        borderRadius: BorderRadius.circular(14), border: Border.all(color: AppColors.border)),
      child: Row(children: [
        Icon(icon, color: AppColors.button, size: 22),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(color: AppColors.primary, fontSize: 13, fontWeight: FontWeight.w700)),
          const SizedBox(height: 5),
          Text(subtitle, style: const TextStyle(color: AppColors.secondaryText, fontSize: 11)),
        ])),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary, elevation: 0, title: const Text('Help & Support')),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(20), children: [
        const Text('How can we help?', style: TextStyle(
          color: AppColors.primary, fontSize: 25, fontWeight: FontWeight.w800)),
        const SizedBox(height: 6),
        const Text('Find answers or get in touch with our team.',
          style: TextStyle(color: AppColors.secondaryText, fontSize: 12)),
        const SizedBox(height: 19),
        _supportCard('Email  ·  support@pawcare.app', 'Typical response  ·  Within 24 hours', Icons.email_outlined),
        _supportCard('FAQs  ·  Terms & Privacy', 'Find answers to common questions', Icons.help_outline),
        const SizedBox(height: 7),
        SizedBox(height: 48, child: ElevatedButton(
          onPressed: () {
            Clipboard.setData(const ClipboardData(text: 'support@pawcare.app'));
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Support email copied to clipboard.')));
          },
          style: ElevatedButton.styleFrom(backgroundColor: AppColors.button,
            foregroundColor: AppColors.white, elevation: 0),
          child: const Text('Contact Support'),
        )),
      ])),
    );
  }
}
