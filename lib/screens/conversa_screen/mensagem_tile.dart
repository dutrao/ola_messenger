import 'package:flutter/material.dart';
import 'package:ola_messenger/model/enum_status_mensagem_remetente.dart';
import 'package:ola_messenger/model/mensagem.dart';
import 'package:ola_messenger/model/enum_status_mensagem_destinatario.dart';
import 'package:ola_messenger/model/status_mensagem_remetente.dart';
import 'package:ola_messenger/storage/storage.dart';
import 'package:provider/provider.dart';

class MensagemTile extends StatefulWidget {
  final Mensagem mensagem;
  StatusMensagemRemetente statusMensagemRemetente;

  MensagemTile({super.key, required this.mensagem, required this.statusMensagemRemetente});

  @override
  State<MensagemTile> createState() => _MensagemTileState();
}

class _MensagemTileState extends State<MensagemTile> {
  @override
  Widget build(BuildContext context) {
    final idUsuario = context.read<Storage>().pegarUsuario()!.uid;
    return Container(
      color: idUsuario == widget.mensagem.idRemetente
          ? Colors.green
          : Colors.white,
      child: Column(
        children: [
          Text(widget.mensagem.texto),
          Row(children: [iconStatus(), Text(horarioEnvio)]),
        ],
      ),
    );
  }

  String get horarioEnvio {
    final horario = widget.statusMensagemRemetente.horarioEnvio;

    return '${horario.hour.toString().padLeft(2, '0')}:${horario.minute.toString().padLeft(2, '0')}';
  }

  Icon iconStatus() {
    switch (widget.statusMensagemRemetente.status) {
      case EnumStatusMensagemRemetente.pentende:
        return Icon(Icons.timer, color: Colors.grey);
      case EnumStatusMensagemRemetente.enviado:
        return Icon(Icons.check, color: Colors.grey);   
    }
  }
}
