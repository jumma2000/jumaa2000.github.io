import 'package:flutter/material.dart';
import '../core/responsive.dart';
import '../data/portfolio_data.dart';
import '../widgets/project_card.dart';
import '../widgets/section_title.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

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
          const SectionTitle('أعمالي'),
          LayoutBuilder(
            builder: (context, constraints) {
              final cross = constraints.maxWidth > 900
                  ? 3
                  : constraints.maxWidth > 600
                      ? 2
                      : 1;
              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: cross,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 1.8,
                ),
                itemCount: PortfolioData.projects.length,
                itemBuilder: (_, i) => ProjectCard(PortfolioData.projects[i]),
              );
            },
          ),
        ],
      ),
    );
  }
}
