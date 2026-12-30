class LoginResponse {
  final String token;
  final int usuarioId;
  final String nombre;
  final String nivel;
  final DateTime expiracion;

  LoginResponse({
    required this.token,
    required this.usuarioId,
    required this.nombre,
    required this.nivel,
    required this.expiracion,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      token: json['token'] as String,
      usuarioId: json['usuarioId'] as int,
      nombre: json['nombre'] as String,
      nivel: json['nivel'] as String,
      expiracion: DateTime.parse(json['expiracion'] as String),
    );
  }
}

class UsuarioMe {
  final int id;
  final String codigo;
  final String nombre;
  final String nivel;

  UsuarioMe({
    required this.id,
    required this.codigo,
    required this.nombre,
    required this.nivel,
  });

  factory UsuarioMe.fromJson(Map<String, dynamic> json) {
    return UsuarioMe(
      id: json['id'] as int,
      codigo: json['codigo'] as String,
      nombre: json['nombre'] as String,
      nivel: json['nivel'] as String,
    );
  }
}

abstract class AuthRepository {
  Future<LoginResponse?> login(String pin);
  Future<UsuarioMe?> getMe();
  Future<void> logout();
}
