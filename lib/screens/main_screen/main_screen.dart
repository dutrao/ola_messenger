import 'dart:async';

import 'package:flutter/material.dart';
import 'package:ola_messenger/model/conversa.dart';
import 'package:ola_messenger/model/mensagem.dart';
import 'package:ola_messenger/model/status_mensagem_destinatario.dart';
import 'package:ola_messenger/model/usuario.dart';
import 'package:ola_messenger/model/usuario_conversa.dart';
import 'package:ola_messenger/screens/home_screen/home_screen.dart';
import 'package:ola_messenger/screens/perfil_screen/perfil_screen.dart';
import 'package:ola_messenger/storage/storage.dart';
import 'package:provider/provider.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  late final Storage storage;
  StreamSubscription? subscriptionConversaNuvem;
  StreamSubscription? subscriptionMensagemNuvem;
  StreamSubscription? subscriptionMensagemLocal;
  StreamSubscription? subscriptionUsuarioConversaNuvem;
  StreamSubscription? subscriptionStatusMensagemDestinatarioNuvem;

  @override
  void initState() {
    super.initState();
    storage = context.read<Storage>();
    Future.microtask(() async {
      await storage.sincronizarUsuarioNuvemParaLocal();
      await storage.atualizarListaTodosUsuarios();
      subscriptionConversaNuvem = storage
          .abrirStreamConversaNuvem(storage.pegarUsuario()!.uid)
          .listen((event) async {
            List<Conversa> listaConversas = [];
            List<UsuarioConversa> listaUsuarioConversas = [];

            final dados = event.docs.map((doc) => doc.data()).toList();

            for (final dado in dados) {
              listaConversas.add(Conversa.fromMap(dado));

              final participantes = Map<String, dynamic>.from(
                dado['participantes'] ?? {},
              );

              for (final participante in participantes.values) {
                listaUsuarioConversas.add(
                  UsuarioConversa.fromMap(
                    Map<String, dynamic>.from(participante),
                  ),
                );
              }
            }

            await storage.adicionarListaConversaLocal(listaConversas);

            await storage.adicionarListaUsuarioConversaLocal(
              listaUsuarioConversas,
            );
          });

      subscriptionMensagemNuvem = storage
          .abrirStreamMensagensIdUsuario(storage.pegarUsuario()!.uid)
          .listen((event) async {
            List<Mensagem> listaMensagens = [];

            final dados = event.docs.map((doc) => doc.data()).toList();

            for (final dado in dados) {
              print('Mensagem recebida: ${dado['idMensagem']}');
              listaMensagens.add(Mensagem.fromMap(dado));
            }

            await storage.adicionarListaMensagensLocal(listaMensagens).then((
              value,
            ) {
              storage.atualizarListaMensagemNuvemParaEntregue(listaMensagens);
            });
          });

      subscriptionStatusMensagemDestinatarioNuvem = storage
          .abrirStreamStatusMensagemDestinatarioNuvem(
            storage.pegarUsuario()!.uid,
          )
          .listen((event) {
            List<StatusMensagemDestinatario> listaStatusMensagemDestinatario =
                event.docs
                    .map((e) => StatusMensagemDestinatario.fromMap(e.data()))
                    .toList();

            try {
              storage.adicionarListaStatusMensagemDestinatarioLocal(
                listaStatusMensagemDestinatario,
              );
              for (final statusMensagemDestinatario
                  in listaStatusMensagemDestinatario) {
                // storage.atualizarStatusMensagemDestinatarioNuvemHorarioEntregue(mensagem, statusMensagemDestinatario)
              }
            } on Exception {}
          });
      print("numero usuarios local: ${storage.listaTodosUsuarios.length}");
      storage.iniciarStreamMensagemLocal();
    });

    
  }

  @override
  dispose() {
    subscriptionConversaNuvem?.cancel();
    subscriptionMensagemNuvem?.cancel();
    subscriptionUsuarioConversaNuvem?.cancel();
    subscriptionStatusMensagemDestinatarioNuvem?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Usuario> listaTodosUsuarios = storage.listaTodosUsuarios;
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
          BottomNavigationBarItem(icon: Icon(Icons.logout), label: "Sair"),
        ],
        onTap: (value) {
          switch (value) {
            case 0:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      HomeScreen(listaTodosUsuarios: listaTodosUsuarios),
                ),
              );
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PerfilScreen()),
              );
            case 2:
              context.read<Storage>().deslogar();
          }
        },
      ),
      appBar: AppBar(title: Text("Olá Messenger")),
      body: HomeScreen(listaTodosUsuarios: listaTodosUsuarios),
    );
  }

  Future<void> sincronizarPrincipaisDadosUsuarioNuvemParaLocal() async {}
}
