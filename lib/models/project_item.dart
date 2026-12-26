class ProjectItem {
  final String title;
  final String description;
  final String tech;
  final String imagePath;
  final String? link;

  const ProjectItem({
    required this.title,
    required this.description,
    required this.tech,
    this.imagePath = '',
    this.link,
  });
}
