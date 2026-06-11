class UserProfile {
  final int userId;
  final String name;
  final String email;
  final String role; // 'ADMIN', 'OWNER', 'CUSTOMER'
  final String contactNumber;

  UserProfile({
    required this.userId,
    required this.name,
    required this.email,
    required this.role,
    required this.contactNumber,
  });

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      userId: json['userId'] as int? ?? 0,
      name: json['name'] as String? ?? '',
      email: json['email'] as String? ?? '',
      role: json['role'] as String? ?? 'CUSTOMER',
      contactNumber: json['contactNumber'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'role': role,
      'contactNumber': contactNumber,
    };
  }
}
