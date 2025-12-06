/// User entity representing the domain model
class User {
  final String id;
  final String firstName;
  final String lastName;
  final String? avatar;

  const User({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.avatar,
  });

  String get fullName => '$firstName $lastName';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          firstName == other.firstName &&
          lastName == other.lastName &&
          avatar == other.avatar;

  @override
  int get hashCode => id.hashCode ^ firstName.hashCode ^ lastName.hashCode ^ avatar.hashCode;
}



