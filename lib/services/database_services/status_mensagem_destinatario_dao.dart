import 'package:drift/drift.dart';
import 'package:ola_messenger/database/database.dart';
import 'package:ola_messenger/model/enum_status_mensagem_destinatario.dart';
import 'package:ola_messenger/model/status_mensagem_destinatario.dart';

class StatusMensagemDestinatarioDao {
  AppDatabase database;
  StatusMensagemDestinatarioDao({required this.database});

  Future<void> adicionarMensagemDestinaraioLocal(
    StatusMensagemDestinatario mensagemDestinatario,
  ) async {
    await database
        .into(database.statusMensagemDestinatarioTabela)
        .insert(
          StatusMensagemDestinatarioTabelaCompanion.insert(
            idDestinatario: mensagemDestinatario.idDestinatario,
            idMensagem: mensagemDestinatario.idMensagem,
            sincronizado: mensagemDestinatario.statusMensagemSincronizado,
             statusMensagemDestinatario:
                mensagemDestinatario.statusMensagemDestinatario.name,
          ),
        );
  }

  Future<void> adicionarOuAtualizarStatusMensagemDestinatarioLocal(
    StatusMensagemDestinatario mensagemDestinatario,
  ) async {
    await database
        .into(database.statusMensagemDestinatarioTabela)
        .insertOnConflictUpdate(
          StatusMensagemDestinatarioTabelaCompanion.insert(
            idDestinatario: mensagemDestinatario.idDestinatario,
            idMensagem: mensagemDestinatario.idMensagem,
            sincronizado: mensagemDestinatario.statusMensagemSincronizado,
             statusMensagemDestinatario:
                mensagemDestinatario.statusMensagemDestinatario.name,
          ),
        );
  }

  Future<void> removerStatusMensagemDestinatarioLocal(
    StatusMensagemDestinatario mensagemDestinatario,
  ) async {
    await (database.delete(database.statusMensagemDestinatarioTabela)..where(
          (tbl) =>
              tbl.idDestinatario.equals(mensagemDestinatario.idDestinatario) &
              tbl.idMensagem.equals(mensagemDestinatario.idMensagem),
        ))
        .go();
  }

  Future<void> adicionarListaStatusMensagemDestinaraioLocal(
    List<StatusMensagemDestinatario> listaMensagemDestinatario,
  ) async {
    await database.batch((batch) {
      batch.insertAllOnConflictUpdate(
        database.statusMensagemDestinatarioTabela,
        listaMensagemDestinatario.map((mensagemDestinatario) {
          return StatusMensagemDestinatarioTabelaCompanion.insert(
            idDestinatario: mensagemDestinatario.idDestinatario,
            idMensagem: mensagemDestinatario.idMensagem,
            sincronizado: mensagemDestinatario.statusMensagemSincronizado,
            statusMensagemDestinatario:
                mensagemDestinatario.statusMensagemDestinatario.name,
          );
        }).toList(),
      );
    });
  }

  Future<List<StatusMensagemDestinatario>>
  buscarListaTodosStatusMensagemDestinatarioLocal() async {
    List<StatusMensagemDestinatario> listaMensagemDestinatario = [];
    final resultados = await database
        .select(database.statusMensagemDestinatarioTabela)
        .get();
    for (final resultado in resultados) {
      listaMensagemDestinatario.add(
        StatusMensagemDestinatario(
          idDestinatario: resultado.idDestinatario,
          idMensagem: resultado.idMensagem,
          horarioRecebimento: resultado.horarioRecebimento,
          horarioLido: resultado.horarioLido,
          statusMensagemSincronizado: resultado.sincronizado,
          statusMensagemDestinatario: EnumStatusMensagemDestinatario.values
              .byName(resultado.statusMensagemDestinatario),
        ),
      );
    }
    return listaMensagemDestinatario;
  }

  Future<StatusMensagemDestinatario>
  buscarMensagemDestinatarioLocalPorIdsComposto(
    String idMensagem,
    String idDestinatario,
  ) async {
    final resultado =
        await (database.select(database.statusMensagemDestinatarioTabela)
              ..where(
                (tbl) =>
                    tbl.idMensagem.equals(idMensagem) &
                    tbl.idDestinatario.equals(idDestinatario),
              ))
            .getSingle();

    return StatusMensagemDestinatario(
      idDestinatario: resultado.idDestinatario,
      idMensagem: resultado.idMensagem,
      horarioRecebimento: resultado.horarioRecebimento,
      horarioLido: resultado.horarioLido,
      statusMensagemSincronizado: resultado.sincronizado,
      statusMensagemDestinatario: EnumStatusMensagemDestinatario.values
              .byName(resultado.statusMensagemDestinatario),
    );
  }
}
