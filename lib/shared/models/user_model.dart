import 'package:equatable/equatable.dart';

/// Shared user model used across features.
class UserModel extends Equatable {
  const UserModel({
    required this.id,
    required this.email,
    this.displayName,
    this.avatarUrl,
    this.isPremium = false,
    this.isGuest = false,
  });

  final String id;
  final String email;
  final String? displayName;
  final String? avatarUrl;
  final bool isPremium;
  final bool isGuest;

  @override
  List<Object?> get props =>
      [id, email, displayName, avatarUrl, isPremium, isGuest];
}
