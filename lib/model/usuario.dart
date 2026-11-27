class Usuario {
  String idUsuario;
  String nome;
  String sobrenome;
  bool usuarioSincronizado;

  Usuario({
    required this.idUsuario,
    required this.nome,
    required this.sobrenome,
    required this.usuarioSincronizado,
  });

  factory Usuario.fromMap(Map<String, dynamic> map) {
    return Usuario(
      idUsuario: map["idUsuario"],
      nome: map["nome"],
      sobrenome: map["sobrenome"],
      usuarioSincronizado: map["usuarioSincronizado"],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "idUsuario": idUsuario,
      "nome": nome,
      "sobrenome": sobrenome,
      "usuarioSincronizado": usuarioSincronizado,
    };
  }
}
