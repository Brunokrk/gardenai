import 'package:gardenai/features/login/domain/entities/user.dart';
import 'package:gardenai/features/login/domain/repositories/auth_repository.dart';

/// UseCase para realizar login
class LoginUseCase {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  /// Executa o login
  Future<User> call(String email, String password) async {
    // Validações básicas podem ser feitas aqui
    if (email.isEmpty || password.isEmpty) {
      throw Exception('Email e senha são obrigatórios');
    }

    return await _repository.login(email, password);
  }
}

