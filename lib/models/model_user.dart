class UserProfile {
  final String id;                // UUID dari auth.users
  final String? roleId;
  final String? internPlaceId;
  final String? kelas;
  final String? img;
  final DateTime? dateOfBirth;
  final DateTime createdAt;

  const UserProfile({
    required this.id,
    this.roleId,
    this.internPlaceId,
    this.kelas,
    this.img,
    this.dateOfBirth,
    required this.createdAt,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      id: json['id'] as String,
      roleId: json['role_id'] as String?,
      internPlaceId: json['internplace_id'] as String?,
      kelas: json['kelas'] as String?,
      img: json['img'] as String?,
      dateOfBirth: json['date_of_birth'] != null
          ? DateTime.parse(json['date_of_birth'])
          : null,
      createdAt: DateTime.parse(json['created_at']),
    );
  }
}
