import '../../domain/entities/user.dart';

/// User model for JSON serialization/deserialization
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.firstName,
    required super.lastName,
    super.avatar,
  });

  /// Creates UserModel from JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? '',
      firstName: json['firstName'] ?? json['first_name'] ?? '',
      lastName: json['lastName'] ?? json['last_name'] ?? '',
      avatar: json['avatar'],
    );
  }

  /// Converts UserModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      if (avatar != null) 'avatar': avatar,
    };
  }

  /// Converts UserModel to User entity
  User toEntity() {
    return User(
      id: id,
      firstName: firstName,
      lastName: lastName,
      avatar: avatar,
    );
  }
}



