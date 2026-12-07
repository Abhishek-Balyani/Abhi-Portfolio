class ExperienceModel {
  final String id;
  final String role;
  final String company;
  final String location;
  final String period;
  final List<String> bulletPoints;
  final List<String> skillsUsed;

  const ExperienceModel({
    required this.id,
    required this.role,
    required this.company,
    required this.location,
    required this.period,
    required this.bulletPoints,
    required this.skillsUsed,
  });
}
