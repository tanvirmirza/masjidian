class ContributorModel {
  final String id;
  final String name;
  final String role;
  final String? email;
  final String? phone;
  final String? profileImage;
  final String? gitHubUrl;
  final String? bio;

  ContributorModel({
    required this.id,
    required this.name,
    required this.role,
    this.email,
    this.phone,
    this.profileImage,
    this.gitHubUrl,
    this.bio,
  });

  factory ContributorModel.fromJson(Map<String, dynamic> json) {
    return ContributorModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      email: json['email'],
      phone: json['phone'],
      profileImage: json['profileImage'],
      gitHubUrl: json['gitHubUrl'],
      bio: json['bio'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'role': role,
      'email': email,
      'phone': phone,
      'profileImage': profileImage,
      'gitHubUrl': gitHubUrl,
      'bio': bio,
    };
  }
}
