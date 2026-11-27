class Conversa {
  String idConversa;
  bool isGrupo;
  bool conversaSincronizado;

  Conversa({
    required this.isGrupo,
    required this.idConversa,
    required this.conversaSincronizado,
  });

  factory Conversa.fromMap(Map<String, dynamic> map) {
    return Conversa(
      idConversa: map['idConversa'] as String,
      isGrupo: map['isGrupo'] as bool, conversaSincronizado: map['conversaSincronizado'] as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'idConversa': idConversa,
      'isGrupo': isGrupo,
      'conversaSincronizado': conversaSincronizado
    };
  }
}
