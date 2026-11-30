import 'package:drift/drift.dart';
import 'package:ola_messenger/database/database.dart';
import 'package:ola_messenger/model/mensagem.dart';
import 'package:ola_messenger/model/enum_status_mensagem_destinatario.dart';

class MensagemDao {
  final AppDatabase database;

  MensagemDao({required this.database});

  Future<void> adicionarMensagemLocal(Mensagem mensagem) async {
    await database
        .into(database.mensagemTabela)
        .insert(
          MensagemTabelaCompanion.insert(
            idMensagem: mensagem.idMensagem,
            idConversa: mensagem.idConversa,
            texto: mensagem.texto,
            sincronizado: mensagem.mensagemSincronizado,
            idRemetente: mensagem.idRemetente,
          ),
        );
  }

  Future<void> removerMensagemLocal(Mensagem mensagem) async {
    await (database.delete(
      database.mensagemTabela,
    )..where((tbl) => tbl.idMensagem.equals(mensagem.idMensagem))).go();
  }

  Future<void> adicionarListaMensagensLocal(
    List<Mensagem> listaMensagens,
  ) async {
    await database.batch((batch) {
      batch.insertAllOnConflictUpdate(
        database.mensagemTabela,
        listaMensagens.map((mensagem) {
          return MensagemTabelaCompanion.insert(
            idMensagem: mensagem.idMensagem,
            idConversa: mensagem.idConversa,
            texto: mensagem.texto,

            sincronizado: mensagem.mensagemSincronizado,
            idRemetente: mensagem.idRemetente,
          );
        }).toList(),
      );
    });
  }

  Future<void> adicionarOuAtualizarMensagemLocal(Mensagem mensagem) async {
    await database
        .into(database.mensagemTabela)
        .insertOnConflictUpdate(
          MensagemTabelaCompanion.insert(
            idMensagem: mensagem.idMensagem,
            idConversa: mensagem.idConversa,
            texto: mensagem.texto,

            sincronizado: mensagem.mensagemSincronizado,
            idRemetente: mensagem.idRemetente,
          ),
        );
  }

  Future<void> atualizarMensagemLocalSincronizadoTrue(Mensagem mensagem) async {
    await database
        .into(database.mensagemTabela)
        .insertOnConflictUpdate(
          MensagemTabelaCompanion.insert(
            idMensagem: mensagem.idMensagem,
            idConversa: mensagem.idConversa,
            texto: mensagem.texto,

            sincronizado: true,
            idRemetente: mensagem.idRemetente,
          ),
        );
  }

  Future<List<Mensagem>> pegarMensagensLocal() async {
    final resultados = await database.select(database.mensagemTabela).get();

    return resultados.map((resultado) {
      return Mensagem(
        idMensagem: resultado.idMensagem,
        idConversa: resultado.idConversa,
        texto: resultado.texto,

        mensagemSincronizado: resultado.sincronizado,
        idRemetente: resultado.idRemetente,
      );
    }).toList();
  }

  Future<List<Mensagem>> buscarListaMensagensPorIdConversa(
    String idConversa,
  ) async {
    List<Mensagem> listaMensagens = [];
    final resultados = await (database.select(
      database.mensagemTabela,
    )..where((tbl) => tbl.idConversa.equals(idConversa))).get();
    for (final resultado in resultados) {
      listaMensagens.add(
        Mensagem(
          idMensagem: resultado.idMensagem,
          texto: resultado.texto,
          idConversa: resultado.idConversa,

          mensagemSincronizado: resultado.sincronizado,
          idRemetente: resultado.idRemetente,
        ),
      );
    }
    return listaMensagens;
  }

  Stream<List<Mensagem>> abrirStreamUltimas100MensagensPorIdConversaLocal(String idConversa) {
    final mensagens = database.mensagemTabela;
    final statusRemetente = database.statusMensagemRemetenteTabela;

    return (database.select(mensagens).join([
            innerJoin(
              statusRemetente,
              statusRemetente.idMensagem.equalsExp(mensagens.idMensagem),
            ),
          ])
          ..where(mensagens.idConversa.equals(idConversa))
          ..orderBy([OrderingTerm.desc(statusRemetente.horarioEnvio)])
          ..limit(100))
        .watch()
        .map((resultados) {
          return resultados
              .map((resultado) {
                final mensagem = resultado.readTable(mensagens);

                return Mensagem(
                  idMensagem: mensagem.idMensagem,
                  idConversa: mensagem.idConversa,
                  texto: mensagem.texto,
                  mensagemSincronizado: mensagem.sincronizado,
                  idRemetente: mensagem.idRemetente,
                );
              })
              .toList()
              .reversed
              .toList();
        });
  }

  Stream<List<Mensagem>> abrirStreamMensagensTodasConversasLocal(){    
    return database.select(database.mensagemTabela).watch().map((resultados) {
          return resultados
              .map((resultado) {                               
                return Mensagem(
                  idMensagem: resultado.idMensagem,
                  idConversa: resultado.idConversa,
                  texto: resultado.texto,
                  mensagemSincronizado: resultado.sincronizado,
                  idRemetente: resultado.idRemetente,
                );
              })
              .toList()
              .reversed
              .toList();
        });
  }
}
