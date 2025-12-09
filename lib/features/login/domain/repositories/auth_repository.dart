import 'package:gardenai/features/login/domain/entities/user.dart';

/// Interface do repositório de autenticação
abstract class AuthRepository {
  /// Realiza login com email e senha
  Future<User> login(String email, String password);

  /// Realiza logout
  Future<void> logout();

  /// Obtém o usuário atual
  Future<User?> getCurrentUser();

  /// Verifica se o usuário está autenticado
  Future<bool> isAuthenticated();
}

