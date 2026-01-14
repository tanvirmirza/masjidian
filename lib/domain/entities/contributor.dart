import 'package:equatable/equatable.dart';

class Contributor extends Equatable {
  final String id;
  final String name;
  final String role;
  final String? email;
  final String? phone;
  final String? profileImage;
  final String? gitHubUrl;
  final String? bio;

  const Contributor({
    required this.id,
    required this.name,
    required this.role,
    this.email,
    this.phone,
    this.profileImage,
    this.gitHubUrl,
    this.bio,
  });

  Contributor copyWith({
    String? id,
    String? name,
    String? role,
    String? email,
    String? phone,
    String? profileImage,
    String? gitHubUrl,
    String? bio,
  }) {
    return Contributor(
      id: id ?? this.id,
      name: name ?? this.name,
      role: role ?? this.role,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      profileImage: profileImage ?? this.profileImage,
      gitHubUrl: gitHubUrl ?? this.gitHubUrl,
      bio: bio ?? this.bio,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    role,
    email,
    phone,
    profileImage,
    gitHubUrl,
    bio,
  ];
}
