import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/responsive.dart';
import '../widgets/section_title.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: 40,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle('تواصل معي'),
          const Text(
            'يسعدني تواصلك لأي استفسار أو فرصة عمل.',
            style: TextStyle(color: AppTheme.secondary, fontSize: 16),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  foregroundColor: AppTheme.primary,
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 14),
                ),
                onPressed: () => _launch('mailto:${AppStrings.email}'),
                icon: const Icon(Icons.email),
                label: const Text('البريد الإلكتروني'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.accent,
                  side: const BorderSide(color: AppTheme.accent),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 14),
                ),
                onPressed: () => _launch('https://wa.me/${AppStrings.phone}'),
                icon: const Icon(Icons.chat),
                label: const Text('واتساب'),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.accent,
                  side: const BorderSide(color: AppTheme.accent),
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 14),
                ),
                onPressed: () => _launch('tel:${AppStrings.phone}'),
                icon: const Icon(Icons.phone),
                label: const Text('اتصال'),
              ),
            ],
          ),
          const SizedBox(height: 30),
          _infoRow(Icons.email, 'البريد', AppStrings.email),
          _infoRow(Icons.phone, 'الهاتف', AppStrings.phoneLocal),
          _infoRow(Icons.chat, 'واتساب', AppStrings.phone),
          _infoRow(Icons.location_on, 'العنوان', AppStrings.address),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.accent, size: 20),
          const SizedBox(width: 10),
          Text('$label: ',
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600)),
          Expanded(
            child: SelectableText(
              value,
              style: const TextStyle(color: AppTheme.secondary),
            ),
          ),
        ],
      ),
    );
  }
}
