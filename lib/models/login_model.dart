enum UserRole { admin, college, coordinator, player }

extension UserRoleX on UserRole {
  /// Value used by the API / mock data, e.g. "ADMIN".
  String get apiValue => name.toUpperCase();

  String get label {
    switch (this) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.college:
        return 'College';
      case UserRole.coordinator:
        return 'Coordinator';
      case UserRole.player:
        return 'Player';
    }
  }
}

class LoginModel {
  final String username;
  final String password;
  final UserRole? role;

  LoginModel({
    required this.username,
    required this.password,
    this.role,
  });

  Map<String, dynamic> toJson() => {
        'username': username,
        'password': password,
        if (role != null) 'role': role!.apiValue,
      };
}