import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ola_messenger/model/enum_status_mensagem_remetente.dart';

class StatusMensagemRemetente {
  String idMensagem;  
  EnumStatusMensagemRemetente status;
  DateTime horarioEnvio;
  bool statusMensagemRemetenteSincronizado;

  StatusMensagemRemetente({
    required this.idMensagem,
    required this.status,
    required this.horarioEnvio,
    required this.statusMensagemRemetenteSincronizado,
  });

  factory StatusMensagemRemetente.fromMap(Map<String, dynamic> map) {
    return StatusMensagemRemetente(
      idMensagem:
          map['idStatusMensagemRemetente'] as String,

      status: EnumStatusMensagemRemetente.values.byName(
        map['status'] as String,
      ),

      horarioEnvio: (map['horarioEnvio'] as Timestamp).toDate(),

      statusMensagemRemetenteSincronizado:
          map['statusMensagemRemetenteSincronizado'] as bool,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'idStatusMensagemRemetente': idMensagem,
      'status': status.name,
      'horarioEnvio': horarioEnvio,
      'statusMensagemRemetenteSincronizado':
          statusMensagemRemetenteSincronizado,
    };
  }
}