import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/api/api_service.dart';

class AuthState {
  final bool loading;
  final String? token;
  final String? role;
  final String? error;

  const AuthState({this.loading = false, this.token, this.role, this.error});

  AuthState copyWith({bool? loading, String? token, String? role, String? error}) {
    return AuthState(
      loading: loading ?? this.loading,
      token: token ?? this.token,
      role: role ?? this.role,
      error: error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  AuthNotifier() : super(const AuthState());

  Future<void> login(String email, String password) async {
    state = state.copyWith(loading: true, error: null);
    try {
      final data = await ApiService.instance.login(email, password);
      final token = data['accessToken'] as String;
      final role = (data['user'] as Map<String, dynamic>)['role'] as String;
      ApiService.instance.token = token;
      state = state.copyWith(loading: false, token: token, role: role);
    } catch (e) {
      state = state.copyWith(loading: false, error: 'Login failed');
    }
  }

  void logout() {
    ApiService.instance.token = null;
    state = const AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) => AuthNotifier());
