import 'package:gardenai/features/login/data/models/user_model.dart';

/// Interface do data source local de autenticação
abstract class AuthLocalDataSource {
  /// Salva o usuário localmente
  Future<void> saveUser(UserModel user);

  /// Obtém o usuário salvo localmente
  Future<UserModel?> getUser();

  /// Remove o usuário salvo localmente
  Future<void> removeUser();
}

/// Implementação do data source local de autenticação
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  UserModel? _cachedUser;

  @override
  Future<void> saveUser(UserModel user) async {
    // Aqui você salvaria no SharedPreferences ou outro storage local
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.setString('user', jsonEncode(user.toJson()));
    _cachedUser = user;
  }

  @override
  Future<UserModel?> getUser() async {
    // Aqui você recuperaria do SharedPreferences
    // final prefs = await SharedPreferences.getInstance();
    // final userJson = prefs.getString('user');
    // if (userJson != null) {
    //   return UserModel.fromJson(jsonDecode(userJson));
    // }
    return _cachedUser;
  }

  @override
  Future<void> removeUser() async {
    // Aqui você removeria do SharedPreferences
    // final prefs = await SharedPreferences.getInstance();
    // await prefs.remove('user');
    _cachedUser = null;
  }
}

