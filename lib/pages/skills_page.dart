import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../core/responsive.dart';
import '../data/portfolio_data.dart';
import '../widgets/section_title.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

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
          const SectionTitle('مهاراتي'),
          ...PortfolioData.skills.entries.map((e) => Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(e.key,
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white)),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: e.value
                          .map((s) => Chip(
                                label: Text(s,
                                    style: const TextStyle(
                                        color: AppTheme.accent)),
                                backgroundColor: AppTheme.card,
                                side: BorderSide(
                                    color: AppTheme.accent.withOpacity(0.3)),
                              ))
                          .toList(),
                    ),
                  ],
                ),
              )),
        ],
      ),
    );
  }
}
