class ProjectModel {
  final String id;
  final String title;
  final String description;
  final String? longDescription;
  final List<String>? bulletPoints;
  final String category; // 'Mobile'
  final List<String> tags;
  final String? imageUrl;
  final String? liveDemoUrl;
  final String? sourceCodeUrl;
  final String? playStoreUrl;
  final String? appStoreUrl;
  final String? playStoreOwnerUrl;
  final String? appStoreOwnerUrl;
  final bool isFeatured;
  final bool isFlagship;

  const ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    this.longDescription,
    this.bulletPoints,
    required this.category,
    required this.tags,
    this.imageUrl,
    this.liveDemoUrl,
    this.sourceCodeUrl,
    this.playStoreUrl,
    this.appStoreUrl,
    this.playStoreOwnerUrl,
    this.appStoreOwnerUrl,
    this.isFeatured = false,
    this.isFlagship = false,
  });
}
