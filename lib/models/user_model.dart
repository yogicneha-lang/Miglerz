class UserModel {
  final String id;
  String name;
  int age;
  String bio;
  bool accepted;

  UserModel({
    required this.id,
    required this.name,
    required this.age,
    required this.bio,
    this.accepted = false,
  });
}
