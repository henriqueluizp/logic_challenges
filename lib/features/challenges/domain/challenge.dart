enum ChallengeLevel { easy, medium, hard }

extension ChallengeLevelLabel on ChallengeLevel {
  String get labelPt {
    switch (this) {
      case ChallengeLevel.easy:
        return 'Fácil';
      case ChallengeLevel.medium:
        return 'Médio';
      case ChallengeLevel.hard:
        return 'Difícil';
    }
  }
}

class Challenge {
  const Challenge({
    required this.id,
    required this.title,
    required this.description,
    required this.solution,
    required this.level,
    this.isCompleted = false,
    required this.languageId,
  });

  final String id;
  final String title;
  final String description;
  final String solution;
  final ChallengeLevel level;
  final bool isCompleted;
  final String languageId;

  Challenge copyWith({
    String? id,
    String? title,
    String? description,
    String? solution,
    ChallengeLevel? level,
    bool? isCompleted,
    String? languageId,
  }) {
    return Challenge(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      solution: solution ?? this.solution,
      level: level ?? this.level,
      isCompleted: isCompleted ?? this.isCompleted,
      languageId: languageId ?? this.languageId,
    );
  }

  factory Challenge.fromJson(Map<String, dynamic> json) {
    return Challenge(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      solution: json['solution'] as String,
      level: ChallengeLevel.values.byName(json['level'] as String),
      isCompleted: json['isCompleted'] as bool? ?? false,
      languageId: json['languageId'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'solution': solution,
      'level': level.name,
      'isCompleted': isCompleted,
      'languageId': languageId,
    };
  }
}
