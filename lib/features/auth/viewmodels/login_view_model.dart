import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repository/login_repository.dart';

final loginViewModelProvider = StateNotifierProvider<LoginViewModel, bool>((ref) {
  final repository = ref.watch(loginRepositoryProvider);
  return LoginViewModel(repository);
});

class LoginViewModel extends StateNotifier<bool> {
  final LoginRepository _repository;

  LoginViewModel(this._repository) : super(false);

  Future<void> login(String username, String password) async {
    try {
      state = true; // Setting loading state
      final user = await _repository.login(username, password);
      state = false; // Reset loading state
      // Handle success - You can store user in a global state or local storage
      print('Logged in user: ${user.username}');
    } catch (e) {
      state = false; // Reset loading state on error
      print('Error: $e');
      throw Exception('Login failed');
    }
  }
}
