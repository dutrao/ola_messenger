class Mensagem {
  String idMensagem;
  String idRemetente;
  String idConversa;
  String texto;
  bool mensagemSincronizado;

  Mensagem({
    required this.idMensagem,
    required this.idRemetente,
    required this.texto,
    required this.idConversa,
    required this.mensagemSincronizado,
  });

  factory Mensagem.fromMap(Map<String, dynamic> map) {
    return Mensagem(
      idMensagem: map['idMensagem'] as String,
      idRemetente: map['idRemetente'] as String,
      idConversa: map['idConversa'] as String,
      texto: map['conteudo'] as String,
      mensagemSincronizado: map['mensagemSincronizado'] as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'idMensagem': idMensagem,
      'idRemetente': idRemetente,
      'idConversa': idConversa,
      'conteudo': texto,
      'mensagemSincronizado': mensagemSincronizado,
    };
  }
}
