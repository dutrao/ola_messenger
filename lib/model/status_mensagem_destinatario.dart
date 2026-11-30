import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ola_messenger/model/enum_status_mensagem_destinatario.dart';

class StatusMensagemDestinatario {
  String idDestinatario;
  String idMensagem;
  DateTime? horarioRecebimento;
  DateTime? horarioLido;
  EnumStatusMensagemDestinatario statusMensagemDestinatario;
  bool statusMensagemSincronizado;

  StatusMensagemDestinatario({
    required this.idDestinatario,
    required this.idMensagem,
    required this.horarioRecebimento,
    required this.horarioLido,
    required this.statusMensagemDestinatario,
    required this.statusMensagemSincronizado,
  });

  factory StatusMensagemDestinatario.fromMap(Map<String, dynamic> map) {
    return StatusMensagemDestinatario(
      idDestinatario: map['idDestinatario'] as String,
      idMensagem: map['idMensagem'] as String,
      horarioRecebimento: map['horarioRecebimento'] != null
          ? (map['horarioRecebimento'] as Timestamp).toDate()
          : null,
      horarioLido: map['horarioLido'] != null
          ? (map['horarioLido'] as Timestamp).toDate()
          : null,
      statusMensagemSincronizado: map['statusMensagemSincronizado'] as bool,
      statusMensagemDestinatario: EnumStatusMensagemDestinatario.values.byName(map['statusMensagemDestinatario'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'idDestinatario': idDestinatario,
      'idMensagem': idMensagem,
      'horarioRecebimento': horarioRecebimento,
      'horarioLido': horarioLido,
      'statusMensagemSincronizado': statusMensagemSincronizado,
      'statusMensagemDestinatario': statusMensagemDestinatario.name
    };
  }
}