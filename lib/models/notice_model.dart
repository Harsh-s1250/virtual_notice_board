class Notice {
  final String title;
  final String description;
  final String type; // Global or Class
  final List<String> targetClasses;
  final String date;

  Notice({
    required this.title,
    required this.description,
    required this.type,
    required this.targetClasses,
    required this.date,
  });
}