class Language {
  const Language({
    required this.id,
    required this.label,
    this.aliases = const [],
  });

  final String id;
  final String label;
  final List<String> aliases;

  factory Language.fromJson(Map<String, dynamic> json) {
    return Language(
      id: json['id'] as String,
      label: json['label'] as String,
      aliases: (json['aliases'] as List<dynamic>?)
              ?.map((alias) => alias as String)
              .toList() ??
          const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      if (aliases.isNotEmpty) 'aliases': aliases,
    };
  }
}
