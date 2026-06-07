class ProfileModel {
  final String name;
  final int age;
  final String bio;
  final String? imagePath;

  const ProfileModel({
    required this.name,
    required this.age,
    required this.bio,
    this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'age': age,
      'bio': bio,
      'imagePath': imagePath,
    };
  }

  factory ProfileModel.fromMap(
    Map<dynamic, dynamic> map,
  ) {
    return ProfileModel(
      name: map['name'] ?? '',
      age: map['age'] ?? 0,
      bio: map['bio'] ?? '',
      imagePath: map['imagePath'],
    );
  }
}