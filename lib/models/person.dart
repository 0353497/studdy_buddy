class Person {
  String name;
  List<String> subjects;
  Map<String, String> availability;
  String? profileText;

  Person({
    required this.name,
    this.subjects = const [],
    this.availability = const {},
    this.profileText,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'subjects': subjects,
      'availability': availability,
      'profileText': profileText,
    };
  }

  factory Person.fromJson(Map<String, dynamic> json) {
    return Person(
      name: json['name'] ?? '',
      subjects: List<String>.from(json['subjects'] ?? []),
      availability: Map<String, String>.from(json['availability'] ?? {}),
      profileText: json['profileText'],
    );
  }
}
