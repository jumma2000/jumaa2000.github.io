import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../models/project_item.dart';

class ProjectCard extends StatelessWidget {
  final ProjectItem project;
  const ProjectCard(this.project, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.accent.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(project.title,
              style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white)),
          const SizedBox(height: 8),
          Text(project.description,
              style: const TextStyle(color: AppTheme.secondary, height: 1.6)),
          const SizedBox(height: 12),
          Text(project.tech,
              style: const TextStyle(color: AppTheme.accent, fontSize: 13)),
        ],
      ),
    );
  }
}
