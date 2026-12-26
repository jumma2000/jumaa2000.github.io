import '../models/project_item.dart';

class PortfolioData {
  static const List<ProjectItem> projects = [
    ProjectItem(
      title: 'نظام إدارة مهام',
      description: 'تطبيق لتنظيم المهام اليومية مع واجهة عربية بسيطة.',
      tech: 'Flutter · Dart',
    ),
    ProjectItem(
      title: 'موقع شخصي',
      description: 'موقع تعريفي متجاوب يعمل على الهاتف والحاسوب.',
      tech: 'Flutter Web',
    ),
    ProjectItem(
      title: 'أداة صيانة',
      description: 'سكربتات لفحص وصيانة أجهزة الحاسب.',
      tech: 'Python · Batch',
    ),
  ];

  static const Map<String, List<String>> skills = {
    'البرمجة': ['Dart', 'Flutter', 'Python', 'C++'],
    'الويب': ['HTML', 'CSS', 'JavaScript'],
    'الصيانة': ['تشخيص الأعطال', 'أنظمة التشغيل', 'الشبكات'],
  };
}