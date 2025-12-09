import 'package:flutter/foundation.dart';
import 'package:gardenai/features/login/domain/usecases/login_usecase.dart';

class LoginViewModel extends ChangeNotifier {
  final LoginUseCase _loginUseCase;

  // ValueNotifiers para os campos de entrada
  final ValueNotifier<String> _email = ValueNotifier<String>('');
  final ValueNotifier<String> _password = ValueNotifier<String>('');
  final ValueNotifier<bool> _isPasswordVisible = ValueNotifier<bool>(false);
  final ValueNotifier<bool> _isLoading = ValueNotifier<bool>(false);
  final ValueNotifier<String?> _errorMessage = ValueNotifier<String?>(null);

  LoginViewModel(this._loginUseCase);

  // Getters
  ValueNotifier<String> get email => _email;
  ValueNotifier<String> get password => _password;
  ValueNotifier<bool> get isPasswordVisible => _isPasswordVisible;
  ValueNotifier<bool> get isLoading => _isLoading;
  ValueNotifier<String?> get errorMessage => _errorMessage;

  // Métodos para atualizar os valores
  void setEmail(String value) {
    if (_email.value != value) {
      _email.value = value;
      _clearError();
    }
  }

  void setPassword(String value) {
    if (_password.value != value) {
      _password.value = value;
      _clearError();
    }
  }

  void togglePasswordVisibility() {
    _isPasswordVisible.value = !_isPasswordVisible.value;
  }

  void _clearError() {
    if (_errorMessage.value != null) {
      _errorMessage.value = null;
    }
  }

  // Validação dos campos
  bool _validateFields() {
    if (_email.value.isEmpty) {
      _errorMessage.value = 'Por favor, insira seu email';
      return false;
    }

    if (!_isValidEmail(_email.value)) {
      _errorMessage.value = 'Por favor, insira um email válido';
      return false;
    }

    if (_password.value.isEmpty) {
      _errorMessage.value = 'Por favor, insira sua senha';
      return false;
    }

    if (_password.value.length < 6) {
      _errorMessage.value = 'A senha deve ter pelo menos 6 caracteres';
      return false;
    }

    return true;
  }

  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Método de login usando o UseCase
  Future<bool> login() async {
    if (!_validateFields()) {
      return false;
    }

    _isLoading.value = true;
    _errorMessage.value = null;

    try {
      final user = await _loginUseCase(_email.value, _password.value);
      _isLoading.value = false;
      return user.id.isNotEmpty;
    } catch (e) {
      _errorMessage.value = e.toString().replaceFirst('Exception: ', '');
      _isLoading.value = false;
      return false;
    }
  }

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _isPasswordVisible.dispose();
    _isLoading.dispose();
    _errorMessage.dispose();
    super.dispose();
  }
}

