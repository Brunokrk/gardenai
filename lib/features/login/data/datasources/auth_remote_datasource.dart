import 'package:gardenai/features/login/data/models/user_model.dart';

/// Interface do data source remoto de autenticação
abstract class AuthRemoteDataSource {
  /// Realiza login remoto
  Future<UserModel> login(String email, String password);
}

/// Implementação do data source remoto de autenticação
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  @override
  Future<UserModel> login(String email, String password) async {
    // Simula uma chamada de API
    await Future.delayed(const Duration(seconds: 2));

    // Aqui você faria a chamada real para a API
    // final response = await http.post(
    //   Uri.parse('$baseUrl/login'),
    //   body: {'email': email, 'password': password},
    // );

    // Por enquanto, retorna um usuário simulado
    return UserModel(
      id: '1',
      email: email,
      name: 'Usuário Teste',
      token: 'mock_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }
}

