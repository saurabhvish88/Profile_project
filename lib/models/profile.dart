class Profile {
  final String id;
  final String name;
  final int age;
  final String imageUrl;
  final String shortBio;
  final String fullBio;
  final List<String> interests;

  Profile({
    required this.id,
    required this.name,
    required this.age,
    required this.imageUrl,
    required this.shortBio,
    required this.fullBio,
    required this.interests,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      age: json['age'] as int? ?? 0,
      imageUrl: json['imageUrl'] as String? ?? '',
      shortBio: json['shortBio'] as String? ?? '',
      fullBio: json['fullBio'] as String? ?? '',
      interests: (json['interests'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'age': age,
      'imageUrl': imageUrl,
      'shortBio': shortBio,
      'fullBio': fullBio,
      'interests': interests,
    };
  }
}

