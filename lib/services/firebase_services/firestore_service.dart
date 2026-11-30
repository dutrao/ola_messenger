import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:ola_messenger/model/conversa.dart';
import 'package:ola_messenger/model/mensagem.dart';
import 'package:ola_messenger/model/status_mensagem_destinatario.dart';
import 'package:ola_messenger/model/usuario.dart';
import 'package:ola_messenger/model/usuario_conversa.dart';

class FirestoreService {
  FirebaseFirestore firestore = FirebaseFirestore.instance;

  Future<void> adicionarUsuarioNuvem(Usuario usuario) async {
    await firestore
        .collection("usuarios")
        .doc(usuario.idUsuario)
        .set(usuario.toMap());
  }

  Future<List<Usuario>> pegarListaUsuarios() async {
    List<Usuario> listaUsuarios = [];
    final respostas = await firestore.collection("usuarios").get();
    for (final resposta in respostas.docs) {
      listaUsuarios.add(Usuario.fromMap(resposta.data()));
    }
    return listaUsuarios;
  }

  Stream<QuerySnapshot<Map<String, dynamic>>>
  abrirStreamUsuarioConversasDoUsuario(String idUsuario) {
    return firestore
        .collectionGroup('usuarioConversas')
        .where('idUsuario', isEqualTo: idUsuario)
        .snapshots();
  }

  //FUNÇÕES RELACIONADAS A MENSAGEM
  Future<void> adicionarMensagemNuvem(
    Mensagem mensagem,
    List<String> idParticipantes,
  ) async {
    await firestore
        .collection('conversas')
        .doc(mensagem.idConversa)
        .collection('mensagens')
        .doc(mensagem.idMensagem)
        .set({
          'idParticipantes': idParticipantes,
          'idMensagem': mensagem.idMensagem,
          'idConversa': mensagem.idConversa,
          'idRemetente': mensagem.idRemetente,
          'conteudo': mensagem.texto,               
          'mensagemSincronizado': mensagem.mensagemSincronizado,
        });
  }

  Future<void> atualizarMensagemNuvemParaEntregue(Mensagem mensagem) async {
    await firestore
        .collection('conversas')
        .doc(mensagem.idConversa)
        .collection('mensagens')
        .doc(mensagem.idMensagem)
        .update({'statusMensagem': 'entregue'});
  }

  Future<void> atualizarListaMensagemNuvemParaEntregue(
    List<Mensagem> mensagens,
  ) async {
    if (mensagens.isEmpty) return;

    final batch = firestore.batch();

    for (final mensagem in mensagens) {
      final referencia = firestore
          .collection('conversas')
          .doc(mensagem.idConversa)
          .collection('mensagens')
          .doc(mensagem.idMensagem);

      batch.update(referencia, {'statusMensagem': 'entregue'});
    }

    await batch.commit();
  }

  Future<void> atualizarListaMensagemNuvemParaLido(
    List<Mensagem> mensagens,
  ) async {
    if (mensagens.isEmpty) return;

    final batch = firestore.batch();

    for (final mensagem in mensagens) {
      final referencia = firestore
          .collection('conversas')
          .doc(mensagem.idConversa)
          .collection('mensagens')
          .doc(mensagem.idMensagem);

      batch.update(referencia, {'statusMensagem': 'lido'});
    }

    await batch.commit();
  }

  Future<void> atualizarMensagemNuvemParaLido(Mensagem mensagem) async {
    await firestore
        .collection('conversas')
        .doc(mensagem.idConversa)
        .collection('mensagens')
        .doc(mensagem.idMensagem)
        .update({'statusMensagem': 'lido'});
  }

  Future<List<Mensagem>> buscarTodasMensagensNuvem(Mensagem mensagem) async {
    List<Mensagem> listaTodasMensagens = [];
    final resultados = await firestore.collection('mensagens').get();
    for (final resultado in resultados.docs) {
      listaTodasMensagens.add(Mensagem.fromMap(resultado.data()));
    }
    return listaTodasMensagens;
  }

  Future<List<String>> buscarListaIdMensagensUsuarioNuvem(
    List<String> listaIdConversas,
  ) async {
    List<String> listaIdMensagens = [];
    final resultados = await firestore
        .collection('mensagens')
        .where('idConversa', whereIn: listaIdConversas)
        .get();
    for (final resultado in resultados.docs) {
      listaIdMensagens.add(resultado.data()['idMensagem']);
    }
    return listaIdMensagens;
  }

  Future<List<Mensagem>> buscarTodasMensagensNuvemPorConversa(
    String idConversa,
  ) async {
    List<Mensagem> listaTodasMensagens = [];
    final resultados = await firestore
        .collection('mensagens')
        .where("idConversa", isEqualTo: idConversa)
        .get();
    for (final resultado in resultados.docs) {
      listaTodasMensagens.add(Mensagem.fromMap(resultado.data()));
    }
    return listaTodasMensagens;
  }

  Future<List<Mensagem>> buscar100MensagensNuvemPorConversa(
    String idConversa,
  ) async {
    List<Mensagem> listaTodasMensagens = [];
    final resultados = await firestore
        .collection('mensagens')
        .where("idConversa", isEqualTo: idConversa)
        .limit(100)
        .orderBy('horarioEnvio', descending: true)
        .get();
    for (final resultado in resultados.docs) {
      listaTodasMensagens.add(Mensagem.fromMap(resultado.data()));
    }
    return listaTodasMensagens.reversed.toList();
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> abrirStreamMensagensIdUsuario(
    String idUsuario,
  ) {
    return firestore
        .collectionGroup('mensagens')
        .where('idParticipantes', arrayContains: idUsuario)
        .snapshots();
  }

  //FUNÇÕES RELACIONADAS A USUARIOCONVERSA

  Future<void> adicionarUsuarioConversaNuvem(
    String idUsuario01,
    String idUsuario02,
    Conversa conversa,
  ) async {
    await firestore.collection('conversas').doc(conversa.idConversa).update({
      'participantes': {
        idUsuario01: {
          'idUsuario': idUsuario01,
          'idConversa': conversa.idConversa,
          'usuarioConversaSincronizado': true,
        },
        idUsuario02: {
          'idUsuario': idUsuario02,
          'idConversa': conversa.idConversa,
          'usuarioConversaSincronizado': true,
        },
      },
    });
  }

  //FUNÇÕES RELACIONADAS A CONVERSA

  Future<void> adicionarConversaNuvem(Conversa conversa) async {
    await firestore
        .collection('conversas')
        .doc(conversa.idConversa)
        .set(conversa.toMap());
  }

  Future<List<String>> buscarListaIdConversasUsuarioNuvem(
    String idUsuario,
  ) async {
    List<String> listaIdConversas = [];
    final resultados = await firestore
        .collection('usuarioConversa')
        .where('idUsuario', isEqualTo: idUsuario)
        .get();
    for (final resultado in resultados.docs) {
      final usuarioConversa = UsuarioConversa.fromMap(resultado.data());
      listaIdConversas.add(usuarioConversa.idConversa);
    }
    return listaIdConversas;
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> abrirStreamConversaNuvem(
    String idUsuario,
  ) {
    return firestore
        .collection('conversas')
        .where('participantes.$idUsuario.idUsuario', isEqualTo: idUsuario)
        .snapshots();
  }

  //FUNÇÕES RELACIONADAS A STATUSMENSAGEMDESTINATARIO

  Future<void> adicionarStatusMensagemDestinatarioNuvem(
    StatusMensagemDestinatario statusMensagemDestinatario,
    Mensagem mensagem,
    List<String> listaIdParticipantes,
  ) async {
    await firestore
        .collection('conversas')
        .doc(mensagem.idConversa)
        .collection('mensagens')
        .doc(mensagem.idMensagem)
        .collection('statusMensagemDestinatarios')
        .doc(statusMensagemDestinatario.idMensagem)
        .set({
          'listaIdsParticipantes': listaIdParticipantes,
          'idMensagem': statusMensagemDestinatario.idMensagem,
          'idDestinatario': statusMensagemDestinatario.idDestinatario,
          'horarioLido': statusMensagemDestinatario.horarioLido,
          'horarioRecebido': statusMensagemDestinatario.horarioRecebimento,
          'statusMensagemSincronizado': true,
          'statusMensagemDestinatario': statusMensagemDestinatario.statusMensagemDestinatario.name
        });
  }

  Future<List<String>> buscarListaConversasNuvemPorUsuario(
    String idUsuario,
  ) async {
    List<String> listaIdConversas = [];
    final resultados = await firestore
        .collection('usuarioConversa')
        .where('idUsuario', isEqualTo: idUsuario)
        .get();
    for (final resultado in resultados.docs) {
      final usuarioConversa = UsuarioConversa.fromMap(resultado.data());
      listaIdConversas.add(usuarioConversa.idConversa);
    }
    return listaIdConversas;
  }

  Future<void> atualizarStatusMensagemDestinatarioNuvemHorarioRecebido(
    StatusMensagemDestinatario statusMensagemDestinatario,
    Mensagem mensagem,
  ) async {
    await firestore
        .collection('conversas')
        .doc(mensagem.idConversa)
        .collection('mensagens')
        .doc(mensagem.idMensagem)
        .collection('statusMensagemDestinatarios')
        .doc(statusMensagemDestinatario.idMensagem)
        .update({'horarioRecebido': DateTime.now()});
  }

  Future<void> atualizarStatusMensagemDestinatarioNuvemHorarioLido(
    StatusMensagemDestinatario statusMensagemDestinatario,
    Mensagem mensagem,
  ) async {
    await firestore
        .collection('conversas')
        .doc(mensagem.idConversa)
        .collection('mensagens')
        .doc(mensagem.idMensagem)
        .collection('statusMensagemDestinatarios')
        .doc(statusMensagemDestinatario.idMensagem)
        .update({'horarioLido': DateTime.now()});
  }

  Stream<QuerySnapshot<Map<String, dynamic>>>
  abrirStreamStatusMensagemDestinatarioNuvem(String idUsuario) {
    return firestore
        .collectionGroup('statusMensagemDestinatarios')
        .where('listaIdsParticipantes', arrayContains: idUsuario)
        .snapshots();
  }
}
