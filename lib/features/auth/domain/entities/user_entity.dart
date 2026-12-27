import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String uid;
  final String name;
  final String email;
  final List<String> favoriteEventIds;

  const UserEntity({
    required this.uid,
    required this.name,
    required this.email,
    this.favoriteEventIds = const [],
  });

  UserEntity copyWith({
    String? uid,
    String? name,
    String? email,
    List<String>? favoriteEventIds,
  }) {
    return UserEntity(
      uid: uid ?? this.uid,
      name: name ?? this.name,
      email: email ?? this.email,
      favoriteEventIds: favoriteEventIds ?? this.favoriteEventIds,
    );
  }

  @override
  List<Object?> get props => [uid, name, email, favoriteEventIds];
}
