class UsuarioConversa {
  String idUsuario;
  String idConversa;
  bool usuarioConversaSincronizado;

  UsuarioConversa({
    required this.idUsuario,
    required this.idConversa,
    required this.usuarioConversaSincronizado,
  });

  factory UsuarioConversa.fromMap(Map<String, dynamic> map) {
    return UsuarioConversa(
      idUsuario: map['idUsuario'] as String,
      idConversa: map['idConversa'] as String,
      usuarioConversaSincronizado: map['usuarioConversaSincronizado'] as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'idUsuario': idUsuario,
      'idConversa': idConversa,
      'usuarioConversaSincronizado': usuarioConversaSincronizado,
    };
  }
}
