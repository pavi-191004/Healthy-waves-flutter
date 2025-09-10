import 'package:flutter/foundation.dart';

class User {
  final String id;
  final String email;
  final String? name; // Can be null if not provided on registration

  User({
    required this.id,
    required this.email,
    this.name,
  });

  // Factory constructor to create a User from a JSON map
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String?,
    );
  }

  @override
  String toString() {
    return 'User(id: $id, email: $email, name: $name)';
  }
}

