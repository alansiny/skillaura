class UserEntity {
  final String id;
  final String fullName;
  final String email;
  final String university;
  final String avatarUrl;
  final List<String> skills;
  final int resumeScore;

  const UserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.university,
    required this.avatarUrl,
    required this.skills,
    required this.resumeScore,
  });
}

