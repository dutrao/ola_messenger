import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:ola_messenger/database/database.dart';
import 'package:ola_messenger/model/conversa.dart';
import 'package:ola_messenger/model/mensagem.dart';
import 'package:ola_messenger/model/status_mensagem_destinatario.dart';
import 'package:ola_messenger/model/usuario.dart';
import 'package:ola_messenger/model/usuario_conversa.dart';
import 'package:ola_messenger/repository/repository.dart';

class Storage extends ChangeNotifier {
  AppDatabase database;
  late Repository repository = Repository(database: database);

  Storage({required this.database});

  StreamSubscription<List<Mensagem>>? subscriptionMensagemLocal;

  ////Variaveis de estado

  List<Usuario> listaTodosUsuarios = [];
  List<String> listaIdConversasUsuarioNuvem = [];
  List<String> listaIdMensagensUsuarioNuvem = [];
  List<Mensagem> listaMensagensTodasConversas = [];

  //FUNÇÕES

  Future<void> fazerLogin(String email, String senha) async {
    await repository.fazerLogin(email, senha);
  }

  Future<void> criarConta(String email, String senha) async {
    await repository.criarConta(email, senha);
  }

  Future<void> deslogar() async {
    await repository.deslogar();
  }

  User? pegarUsuario() {
    return repository.pegarUsuario();
  }

  ////FUNÇÕES RELACIONADAS A USUARIO
  Future<void> adicionarUsuarioLocal(Usuario usuario) async {
    await repository.adicionarUsuarioLocal(usuario);
  }

  Future<void> adicionarUsuarioNuvem(Usuario usuario) async {
    await repository.adicionarUsuarioNuvem(usuario);
  }

  Future<List<Usuario>> pegarListaUsuarios() async {
    return await repository.pegarListaUsuarios();
  }

  Future<void> atualizarListaTodosUsuarios() async {
    listaTodosUsuarios = await repository.pegarListaUsuarios();
    notifyListeners();
  }

  ////FUNÇÕES RELACIONADAS A USUARIOCONVERSA
  Future<void> adicionarUsuarioConversaLocal(
    UsuarioConversa usuarioConversa,
  ) async {
    await repository.adicionarUsuarioConversaLocal(usuarioConversa);
  }

  Future<void> adicionarUsuarioConversaNuvem(
    String idUsuario01,
    String idUsuario02,
    Conversa conversa,
  ) async {
    await repository.adicionarUsuarioConversaNuvem(
      idUsuario01,
      idUsuario02,
      conversa,
    );
  }

  Future<void> adicionarListaUsuarioConversaLocal(
    List<UsuarioConversa> listaUsuarioConversas,
  ) async {
    await repository.adicionarListaUsuarioConversaLocal(listaUsuarioConversas);
  }

  Future<void> adicionarOuAtualizarUsuarioConversaLocal(
    UsuarioConversa usuarioConversa,
  ) async {
    await repository.adicionarOuAtualizarUsuarioConversaLocal(usuarioConversa);
  }

  Future<void> removerUsuarioConversaLocal(
    UsuarioConversa usuarioConversa,
  ) async {
    await repository.removerUsuarioConversaLocal(usuarioConversa);
  }

  Future<Conversa?> pegarConversaEntreDoisUsuariosLocal(
    String idUsuario01,
    String idUsuario02,
  ) async {
    return await repository.pegarConversaEntreDoisUsuariosLocal(
      idUsuario01,
      idUsuario02,
    );
  }

  ////FUNÇÕES RELACIONADAS A CONVERSA
  Future<void> adicionarConversaLocal(Conversa conversa) async {
    await repository.adicionarConversaLocal(conversa);
  }

  Future<void> adicionarConversaNuvem(Conversa conversa) async {
    await repository.adicionarConversaNuvem(conversa);
  }

  Future<void> adicionarListaConversaLocal(
    List<Conversa> listaConversas,
  ) async {
    await repository.adicionarListaConversaLocal(listaConversas);
  }

  Future<void> adicionarOuAtualizarConversaLocal(Conversa conversa) async {
    await repository.adicionarOuAtualizarConversaLocal(conversa);
  }

  Future<List<String>> buscarListaIdConversasUsuarioNuvem(
    String idUsuario,
  ) async {
    return await repository.buscarListaIdConversasUsuarioNuvem(idUsuario);
  }

  Future<void> removerConversaLocal(Conversa conversa) async {
    await repository.removerConversaLocal(conversa);
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> abrirStreamConversaNuvem(
    String idUsuario,
  ) {
    return repository.abrirStreamConversaNuvem(idUsuario);
  }

  ////FUNÇÕES RELACIONADAS A MENSAGEM
  Future<void> adicionarMensagemLocal(Mensagem mensagem) async {
    await repository.adicionarMensagemLocal(mensagem);
  }

  Future<void> adicionarMensagemNuvem(
    Mensagem mensagem,
    List<String> idParticipantes,
  ) async {
    await repository.adicionarMensagemNuvem(mensagem, idParticipantes);
  }

  Future<void> adicionarListaMensagensLocal(
    List<Mensagem> listaMensagens,
  ) async {
    await repository.adicionarListaMensagensLocal(listaMensagens);
  }

  Future<void> adicionarOuAtualizarMensagemLocal(Mensagem mensagem) async {
    await repository.adicionarOuAtualizarMensagemLocal(mensagem);
  }

  Future<void> atualizarListaMensagemNuvemParaEntregue(List<Mensagem> listaMensagens) async {
    await repository.atualizarListaMensagemNuvemParaEntregue(listaMensagens);
  }

  Future<void> atualizarListaMensagemNuvemParaLido(List<Mensagem> listaMensagens) async {
    await repository.atualizarListaMensagemNuvemParaLido(listaMensagens);
  }

  Future<void> atualizarMensagemLocalSincronizadoTrue(Mensagem mensagem) async {
    await repository.atualizarMensagemLocalSincronizadoTrue(mensagem);
  }

  Stream<List<Mensagem>> abrirStreamMensagensLocal(String idConversa) {
    return repository.abrirStreamMensagensLocal(idConversa);
  }

   void iniciarStreamMensagemLocal() {
    subscriptionMensagemLocal ??=
        abrirStreamMensagensTodasConversasLocal()
            .listen((event) {
              listaMensagensTodasConversas = event;
              notifyListeners();
            });
  }

  Future<void> cancelarStreamMensagemLocal() async {
    await subscriptionMensagemLocal?.cancel();
    subscriptionMensagemLocal = null;
  }

  Future<void> buscarTodasMensagensNuvemPorConversa(String idConversa) async {
    await repository.buscarTodasMensagensNuvemPorConversa(idConversa);
  }

  Future<void> buscar100MensagensNuvemPorConversa(String idConversa) async {
    await repository.buscar100MensagensNuvemPorConversa(idConversa);
  }

  Future<List<String>> buscarListaIdMensagensUsuarioNuvem(
    List<String> listaIdConversas,
  ) async {
    return await repository.buscarListaIdMensagensUsuarioNuvem(
      listaIdConversas,
    );
  }

  Future<List<Mensagem>> buscarListaMensagensPorConversa(
    String idConversa,
  ) async {
    return await repository.buscarListaMensagensPorConversa(idConversa);
  }

  Future<void> removerMensagemLocal(Mensagem mensagem) async {
    await repository.removerMensagemLocal(mensagem);
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> abrirStreamMensagensIdUsuario(
    String idUsuario,
  ) {
    return repository.abrirStreamMensagensIdUsuario(idUsuario);
  }

  Stream<List<Mensagem>> abrirStreamMensagensTodasConversasLocal() {
    return repository.abrirStreamMensagensTodasConversasLocal();
  }

  ////FUNÇÕES RELACIONADAS A SINCRONIZAÇÃO
  Future<void> sincronizarUsuarioNuvemParaLocal() async {
    await repository.sincronizarUsuarioNuvemParaLocal();
  }

  // FUNÇÕES RELACIONADAS A STATUSMENSAGEMDESTINATARIO
  Future<void> adicionarStatusMensagemDestinatarioLocal(
    StatusMensagemDestinatario mensagemDestinatario,
  ) async {
    await repository.adicionarMensagemDestinatarioLocal(mensagemDestinatario);
  }

  Future<void> adicionarStatusMensagemDestinatarioNuvem(
    StatusMensagemDestinatario mensagemDestinatario,
    Mensagem mensagem,
    List<String> listaIdParticipantes,
  ) async {
    await repository.adicionarStatusMensagemDestinatarioNuvem(
      mensagemDestinatario,
      mensagem,
      listaIdParticipantes,
    );
  }

  Future<void> atualizarStatusMensagemDestinatarioNuvemHorarioLido(
    Mensagem mensagem,
    StatusMensagemDestinatario statusMensagemDestinatario,
  ) async {
    await repository.atualizarStatusMensagemDestinatarioNuvemHorarioLido(
      mensagem,
      statusMensagemDestinatario,
    );
  }

  Future<void> atualizarMensagemLidaNuvem(Mensagem mensagem) async {
    await repository.atualizarMensagemNuvemLida(mensagem);
  }

  Future<void> atualizarStatusMensagemDestinatarioNuvemHorarioEntregue(
    Mensagem mensagem,
    StatusMensagemDestinatario statusMensagemDestinatario,
  ) async {
    await repository.atualizarStatusMensagemDestinatarioNuvemHorarioEntregue(
      mensagem,
      statusMensagemDestinatario,
    );
  }

  Future<void> atualizarMensagemEntregueNuvem(Mensagem mensagem) async {
    await repository.atualizarMensagemNuvemEntregue(mensagem);
  }

  Future<void> adicionarListaStatusMensagemDestinatarioLocal(
    List<StatusMensagemDestinatario> listaStatusMensagemDestinatario,
  ) async {
    await repository.adicionarListaStatusMensagemDestinatarioLocal(
      listaStatusMensagemDestinatario,
    );
  }

  Future<void> adicionarOuAtualizarStatusMensagemDestinatarioLocal(
    StatusMensagemDestinatario mensagemDestinatario,
  ) async {
    await repository.adicionarOuAtualizarMensagemDestinatarioLocal(
      mensagemDestinatario,
    );
  }

  Future<void> removerStatusMensagemDestinatarioLocal(
    StatusMensagemDestinatario mensagemDestinatario,
  ) async {
    await repository.removerStatusMensagemDestinatarioLocal(
      mensagemDestinatario,
    );
  }

  Stream<QuerySnapshot<Map<String, dynamic>>>
  abrirStreamStatusMensagemDestinatarioNuvem(String idUsuario) {
    return repository.abrirStreamStatusMensagemDestinatarioNuvem(idUsuario);
  }

  Future<List<StatusMensagemDestinatario>>
  buscarListaTodosStatusMensagemDestinatarioLocal() async {
    return await repository.buscarListaTodosStatusMensagemDestinatarioLocal();
  }

  Future<StatusMensagemDestinatario>
  buscarMensagemDestinatarioLocalPorIdsComposto(
    String idMensagem,
    String idDestinatario,
  ) async {
    return await repository.buscarMensagemDestinatarioLocalPorIdsComposto(
      idMensagem,
      idDestinatario,
    );
  }
}
