// lib/modules/user_model.dart
class UserModel {
  final String id;
  final String? ename;        // اجعلها nullable (تقبل null)
  final String? email;
  final int? coins      ;  // اجعلها nullable
  final String? avatar_url;   // اجعلها nullable
  final String? created_at;
  final String? role;   // اجعلها nullable

  UserModel({
    required this.id,
    this.ename,               // مش required
    this.email,
    this.coins,               // مش required
    this.avatar_url,          // مش required
    this.created_at,   
    this.role,       // مش required
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id']?.toString() ?? '',  // تحويل لأمان
      ename: json['ename'],              // ممكن يكون null
      email: json['email'], 
      coins: json['coins'],             // ممكن يكون null
      avatar_url: json['avatar_url'],    // ممكن يكون null
      created_at: json['created_at'],
      role: json['role'],    // ممكن يكون null
    );
  }
}