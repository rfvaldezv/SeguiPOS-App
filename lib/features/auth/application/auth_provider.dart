import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import '../../../core/network/dio_client.dart';
import '../domain/auth_repository.dart';
import '../domain/auth_repository_impl.dart';

final dioProvider = Provider((ref) => DioClient.create());

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(ref.read(dioProvider));
});

class AuthState {
  final UsuarioMe? usuario;
  final bool cargando;
  final String? error;

  AuthState({this.usuario, this.cargando = false, this.error});

  AuthState copyWith({
    UsuarioMe? usuario,
    bool? cargando,
    String? error,
  }) {
    return AuthState(
      usuario: usuario ?? this.usuario,
      cargando: cargando ?? this.cargando,
      error: error ?? this.error,
    );
  }
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repository;

  AuthNotifier(this._repository) : super(AuthState());

  Future<bool> login(String pin) async {
    state = state.copyWith(cargando: true, error: null);
    try {
      final result = await _repository.login(pin);
      if (result != null) {
        final usuario = UsuarioMe(
          id: result.usuarioId,
          codigo: '',
          nombre: result.nombre,
          nivel: result.nivel,
        );
        state = AuthState(usuario: usuario);
        return true;
      } else {
        state = state.copyWith(cargando: false, error: 'PIN incorrecto');
        return false;
      }
    } catch (e) {
      state = state.copyWith(cargando: false, error: 'Error de conexión');
      return false;
    }
  }

  Future<void> logout() async {
    await _repository.logout();
    state = AuthState();
  }
}

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(ref.read(authRepositoryProvider));
});
