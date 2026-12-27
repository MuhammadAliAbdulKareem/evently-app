import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently_app/features/auth/domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.uid,
    required super.name,
    required super.email,
    super.favoriteEventIds,
  });

  factory UserModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? const <String, dynamic>{};
    final rawFavorites = data['favoriteEventIds'];
    final favoriteIds = rawFavorites is List
        ? rawFavorites.whereType<String>().toList()
        : const <String>[];

    return UserModel(
      uid: (data['uid'] as String?) ?? doc.id,
      name: (data['name'] as String?) ?? '',
      email: (data['email'] as String?) ?? '',
      favoriteEventIds: favoriteIds,
    );
  }

  /// Matches the strict allowlist in `firestore.rules` for `users/{uid}` create.
  Map<String, dynamic> toCreateFirestore() {
    return {
      'uid': uid,
      'name': name.trim(),
      'email': email.trim(),
      'favoriteEventIds': favoriteEventIds,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }
}
