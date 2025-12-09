import 'package:gardenai/features/login/domain/entities/user.dart';

/// Modelo de dados do usuário
class UserModel extends User {
  const UserModel({
    required super.id,
    required super.email,
    super.name,
    super.token,
  });

  /// Cria um UserModel a partir de um JSON
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      email: json['email'] as String,
      name: json['name'] as String?,
      token: json['token'] as String?,
    );
  }

  /// Converte o UserModel para JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'name': name,
      'token': token,
    };
  }

  /// Cria um UserModel a partir de uma entidade User
  factory UserModel.fromEntity(User user) {
    return UserModel(
      id: user.id,
      email: user.email,
      name: user.name,
      token: user.token,
    );
  }
}

