import 'package:flutter/material.dart';
import '../core/app_strings.dart';
import '../core/app_theme.dart';
import '../core/responsive.dart';

class HomePage extends StatelessWidget {
  final ValueChanged<int> goTo;
  const HomePage({super.key, required this.goTo});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: Responsive.horizontalPadding(context),
        vertical: 60,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(AppStrings.title,
              style: const TextStyle(color: AppTheme.accent, fontSize: 18)),
          const SizedBox(height: 16),
          Text(
            AppStrings.name,
            style: TextStyle(
              fontSize: Responsive.isMobile(context) ? 32 : 52,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 20),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 650),
            child: Text(
              AppStrings.heroTagline,
              style: const TextStyle(
                  color: AppTheme.secondary, fontSize: 17, height: 1.8),
            ),
          ),
          const SizedBox(height: 30),
          Wrap(
            spacing: 14,
            runSpacing: 14,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accent,
                  foregroundColor: AppTheme.primary,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
                ),
                onPressed: () => goTo(2),
                child: const Text('عرض أعمالي'),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppTheme.accent,
                  side: const BorderSide(color: AppTheme.accent),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 26, vertical: 16),
                ),
                onPressed: () => goTo(4),
                child: const Text('تواصل معي'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
