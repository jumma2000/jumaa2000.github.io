import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../core/app_strings.dart';

class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppTheme.card,
      child: Text(
        '© ${DateTime.now().year} ${AppStrings.name}',
        textAlign: TextAlign.center,
        style: const TextStyle(color: AppTheme.secondary, fontSize: 13),
      ),
    );
  }
}
