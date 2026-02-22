class Job {
  final String id;
  final String title;
  final String company;
  final String location;
  final String description;
  final List<String> requiredSkills;
  final int matchScore;
  final String type; // Remote, Hybrid, On-site
  final String salary;
  final String logo;
  final bool saved;
  final String postedAt;

  const Job({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    required this.description,
    required this.requiredSkills,
    required this.matchScore,
    required this.type,
    required this.salary,
    required this.logo,
    this.saved = false,
    required this.postedAt,
  });

  Job copyWith({bool? saved}) {
    return Job(
      id: id,
      title: title,
      company: company,
      location: location,
      description: description,
      requiredSkills: requiredSkills,
      matchScore: matchScore,
      type: type,
      salary: salary,
      logo: logo,
      saved: saved ?? this.saved,
      postedAt: postedAt,
    );
  }
}

