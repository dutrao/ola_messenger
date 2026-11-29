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

  ////Variaveis de estado

  List<Usuario> listaTodosUsuarios = [];
  List<String> listaIdConversasUsuarioNuvem = [];
  List<String> listaIdMensagensUsuarioNuvem = [];

  //FUNÇÕES

  Future<void> fazerLogin(String email, String senha) async {
    await repository.fazerLogin(email, senha);
    return null;
  }

  Future<void> criarConta(String email, String senha) async {
    await repository.criarConta(email, senha);
    return null;
  }

  Future<void> deslogar() async {
    await repository.deslogar();
    return null;
  }

  User? pegarUsuario() {
    return repository.pegarUsuario();
  }

  ////FUNÇÕES RELACIONADAS A USUARIO
  Future<void> adicionarUsuarioLocal(Usuario usuario) async {
    await repository.adicionarUsuarioLocal(usuario);
    return null;
  }

  Future<void> adicionarUsuarioNuvem(Usuario usuario) async {
    await repository.adicionarUsuarioNuvem(usuario);
    return null;
  }

  Future<List<Usuario>> pegarListaUsuarios() async {
    return await repository.pegarListaUsuarios();
  }

  Future<void> atualizarListaTodosUsuarios() async {
    listaTodosUsuarios = await repository.pegarListaUsuarios();
    notifyListeners();
    return null;
  }

  ////FUNÇÕES RELACIONADAS A USUARIOCONVERSA
  Future<void> adicionarUsuarioConversaLocal(
    UsuarioConversa usuarioConversa,
  ) async {
    await repository.adicionarUsuarioConversaLocal(usuarioConversa);
    return null;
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
    return null;
  }

  Future<void> adicionarListaUsuarioConversaLocal(
    List<UsuarioConversa> listaUsuarioConversas,
  ) async {
    await repository.adicionarListaUsuarioConversaLocal(listaUsuarioConversas);
    return null;
  }

  Future<void> adicionarOuAtualizarUsuarioConversaLocal(
    UsuarioConversa usuarioConversa,
  ) async {
    await repository.adicionarOuAtualizarUsuarioConversaLocal(usuarioConversa);
    return null;
  }

  Future<void> removerUsuarioConversaLocal(
    UsuarioConversa usuarioConversa,
  ) async {
    await repository.removerUsuarioConversaLocal(usuarioConversa);
    return null;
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
    return null;
  }

  Future<void> adicionarConversaNuvem(Conversa conversa) async {
    await repository.adicionarConversaNuvem(conversa);
    return null;
  }

  Future<void> adicionarListaConversaLocal(
    List<Conversa> listaConversas,
  ) async {
    await repository.adicionarListaConversaLocal(listaConversas);
    return null;
  }

  Future<void> adicionarOuAtualizarConversaLocal(Conversa conversa) async {
    await repository.adicionarOuAtualizarConversaLocal(conversa);
    return null;
  }

  Future<List<String>> buscarListaIdConversasUsuarioNuvem(
    String idUsuario,
  ) async {
    return await repository.buscarListaIdConversasUsuarioNuvem(idUsuario);
  }

  Future<void> removerConversaLocal(Conversa conversa) async {
    await repository.removerConversaLocal(conversa);
    return null;
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> abrirStreamConversaNuvem(
    String idUsuario,
  ) {
    return repository.abrirStreamConversaNuvem(idUsuario);
  }

  ////FUNÇÕES RELACIONADAS A MENSAGEM
  Future<void> adicionarMensagemLocal(Mensagem mensagem) async {
    await repository.adicionarMensagemLocal(mensagem);
    return null;
  }

  Future<void> adicionarMensagemNuvem(
    Mensagem mensagem,
    List<String> idParticipantes,
  ) async {
    await repository.adicionarMensagemNuvem(mensagem, idParticipantes);
    return null;
  }

  Future<void> adicionarListaMensagensLocal(
    List<Mensagem> listaMensagens,
  ) async {
    await repository.adicionarListaMensagensLocal(listaMensagens);
    return null;
  }

  Future<void> adicionarOuAtualizarMensagemLocal(Mensagem mensagem) async {
    await repository.adicionarOuAtualizarMensagemLocal(mensagem);
    return null;
  }

  Future<void> atualizarMensagemLocalSincronizadoTrue(Mensagem mensagem) async {
    await repository.atualizarMensagemLocalSincronizadoTrue(mensagem);
    return null;
  }

  Stream<List<Mensagem>> abrirStreamMensagensLocal(String idConversa) {
    return repository.abrirStreamMensagensLocal(idConversa);
  }

  Future<void> buscarTodasMensagensNuvemPorConversa(String idConversa) async {
    await repository.buscarTodasMensagensNuvemPorConversa(idConversa);
    return null;
  }

  Future<void> buscar100MensagensNuvemPorConversa(String idConversa) async {
    await repository.buscar100MensagensNuvemPorConversa(idConversa);
    return null;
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
    return null;
  }

  Stream<QuerySnapshot<Map<String, dynamic>>> abrirStreamMensagensIdUsuario(
    String idUsuario,
  ) {
    return repository.abrirStreamMensagensIdUsuario(idUsuario);
  }

  ////FUNÇÕES RELACIONADAS A SINCRONIZAÇÃO
  Future<void> sincronizarUsuarioNuvemParaLocal() async {
    await repository.sincronizarUsuarioNuvemParaLocal();
    return null;
  }

  // FUNÇÕES RELACIONADAS A STATUSMENSAGEMDESTINATARIO
  Future<void> adicionarStatusMensagemDestinatarioLocal(
    StatusMensagemDestinatario mensagemDestinatario,
  ) async {
    await repository.adicionarMensagemDestinatarioLocal(mensagemDestinatario);
    return null;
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
    return null;
  }

  Future<void> atualizarStatusMensagemDestinatarioNuvemHorarioLido(
    Mensagem mensagem,
    StatusMensagemDestinatario statusMensagemDestinatario,
  ) async {
    await repository.atualizarStatusMensagemDestinatarioNuvemHorarioLido(
      mensagem,
      statusMensagemDestinatario,
    );
    return null;
  }
github
  Future<void> Future<void> atualizarMensagemLidaNuvem(Mensagem mensagem) async {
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
    return null;
  }

  Future<void> atualizarMensagemEntregueNuvem(Mensagem mensagem) async {
    await repository.atualizarMensagemNuvemEntregue(mensagem);
    return null;
  }

  Future<void> adicionarListaStatusMensagemDestinatarioLocal(
    List<StatusMensagemDestinatario> listaStatusMensagemDestinatario,
  ) async {
    await repository.adicionarListaStatusMensagemDestinatarioLocal(
      listaStatusMensagemDestinatario,
    );
    return null;
  }

  Future<void> adicionarOuAtualizarStatusMensagemDestinatarioLocal(
    StatusMensagemDestinatario mensagemDestinatario,
  ) async {
    await repository.adicionarOuAtualizarMensagemDestinatarioLocal(
      mensagemDestinatario,
    );
    return null;
  }

  Future<void> removerStatusMensagemDestinatarioLocal(
    StatusMensagemDestinatario mensagemDestinatario,
  ) async {
    await repository.removerStatusMensagemDestinatarioLocal(
      mensagemDestinatario,
    );
    return null;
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
