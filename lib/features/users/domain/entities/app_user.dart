class AppUser {
  const AppUser({
    required this.id,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.avatarUrl,
  });

  final int id;
  final String email;
  final String firstName;
  final String lastName;
  final String avatarUrl;

  String get fullName => '$firstName $lastName';
}
