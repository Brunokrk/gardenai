import 'package:gardenai/features/login/data/datasources/auth_local_datasource.dart';
import 'package:gardenai/features/login/data/datasources/auth_remote_datasource.dart';
import 'package:gardenai/features/login/domain/entities/user.dart';
import 'package:gardenai/features/login/domain/repositories/auth_repository.dart';

/// Implementação do repositório de autenticação
class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl({
    required AuthRemoteDataSource remoteDataSource,
    required AuthLocalDataSource localDataSource,
  })  : _remoteDataSource = remoteDataSource,
        _localDataSource = localDataSource;

  @override
  Future<User> login(String email, String password) async {
    try {
      // Busca do data source remoto
      final userModel = await _remoteDataSource.login(email, password);

      // Salva localmente
      await _localDataSource.saveUser(userModel);

      return userModel;
    } catch (e) {
      throw Exception('Erro ao fazer login: ${e.toString()}');
    }
  }

  @override
  Future<void> logout() async {
    await _localDataSource.removeUser();
  }

  @override
  Future<User?> getCurrentUser() async {
    final userModel = await _localDataSource.getUser();
    return userModel;
  }

  @override
  Future<bool> isAuthenticated() async {
    final user = await getCurrentUser();
    return user != null;
  }
}

