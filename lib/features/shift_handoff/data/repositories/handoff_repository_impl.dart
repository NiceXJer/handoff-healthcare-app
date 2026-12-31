import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/handoff_repository.dart';
import '../datasources/ai_proxy_datasource.dart';
import '../models/ai_response.dart';

class HandoffRepositoryImpl implements HandoffRepository {
  HandoffRepositoryImpl(this.db, this.ai);
  final AppDatabase db;
  final AiProxyDatasource ai;

  @override
  Future<PatientSummary> summary(String id) async {
    final p = await (db.select(db.patients)..where((t) => t.id.equals(id))).getSingle();
    final al = await (db.select(db.allergyIntolerances)..where((t) => t.patientId.equals(id))).get();
    final meds = await (db.select(db.medicationRequests)..where((t) => t.patientId.equals(id))).get();
    final adm = await (db.select(db.medicationAdministrations)..where((t) => t.patientId.equals(id))).get();
    final tasks = await (db.select(db.careTasks)..where((t) => t.patientId.equals(id))).get();
    final obs = await (db.select(db.observations)..where((t) => t.patientId.equals(id))).get();
    return PatientSummary(
      id: id,
      name: p.name,
      allergies: [for (final a in al) if (a.substance != null) a.substance!],
      noKnownAllergy: al.any((a) => a.noKnownAllergy),
      medications: [for (final m in meds) if (m.status == 'active') m.medication],
      refused: [
        for (final a in adm)
          if (a.status == 'not-done') meds.firstWhere((m) => m.id == a.requestId).medication
      ],
      openTasks: [for (final t in tasks) if (t.status != 'completed') t.description],
      observations: [for (final o in obs) '${o.code}: ${o.value}'],
    );
  }

  @override
 @override
Future<HandoffDraft> draft(String patientId) async {
  final query = db.select(db.handoffDrafts)
    ..where((t) => t.patientId.equals(patientId))
    ..orderBy([
      (t) => OrderingTerm(
          expression: const CustomExpression<int>('rowid'),
          mode: OrderingMode.desc),
    ])
    ..limit(1);

  var d = await query.getSingleOrNull();
  if (d == null) {
    await db.into(db.handoffDrafts).insert(HandoffDraftsCompanion.insert(
        id: 'd-$patientId', patientId: patientId, note: ''));
    d = await query.getSingle();
  }
  return HandoffDraft(
      id: d.id,
      note: d.note,
      revision: d.noteRevision,
      aiChecked: d.aiCheckedRevision == d.noteRevision,
      signedOffBy: d.signedOffBy);
}

@override
Future<void> startNewHandoff(String patientId) async {
  if (!(await draft(patientId)).signed) return;
  await db.into(db.handoffDrafts).insert(HandoffDraftsCompanion.insert(
      id: 'd-$patientId-${DateTime.now().microsecondsSinceEpoch}',
      patientId: patientId,
      note: ''));
}

  /// A changed note invalidates every earlier check and decision.
  @override
  Future<void> saveNote(String patientId, String note) => db.transaction(() async {
        final d = await draft(patientId);
        if (d.signed || d.note == note) return;
        await (db.delete(db.discrepancyFlags)..where((t) => t.draftId.equals(d.id))).go();
        await (db.update(db.handoffDrafts)..where((t) => t.id.equals(d.id))).write(
            HandoffDraftsCompanion(note: Value(note), noteRevision: Value(d.revision + 1),
                aiCheckedRevision: const Value(null),
                syncStatus: const Value(SyncStatus.pending)));
      });

  @override
  Future<List<DiscrepancyFlag>> flags(String draftId) async {
    final rows = await (db.select(db.discrepancyFlags)..where((t) => t.draftId.equals(draftId))).get();
    return [
      for (final r in rows)
        DiscrepancyFlag(id: r.id, message: r.message, source: r.source,
            status: r.status, edit: r.clinicianEdit)
    ];
  }

  @override
  Future<void> addFlags(HandoffDraft d, FlagSource source, List<String> messages) async {
    for (final m in messages) {
      await db.into(db.discrepancyFlags).insert(
          DiscrepancyFlagsCompanion.insert(id: '${d.id}-${d.revision}-${m.hashCode}',
              draftId: d.id, noteRevision: d.revision, source: source, message: m),
          mode: InsertMode.insertOrIgnore);
    }
  }

  @override
  Future<void> resolve(String flagId, FlagStatus status, String? edit) =>
      (db.update(db.discrepancyFlags)..where((t) => t.id.equals(flagId))).write(
          DiscrepancyFlagsCompanion(status: Value(status), clinicianEdit: Value(edit)));

  @override
  Future<AiResult> askAi(HandoffDraft d, PatientSummary p) async =>
      parseAiResponse(await ai.check(d.note, p));

  @override
  Future<void> markAiChecked(HandoffDraft d) =>
      (db.update(db.handoffDrafts)..where((t) => t.id.equals(d.id)))
          .write(HandoffDraftsCompanion(aiCheckedRevision: Value(d.revision)));

  @override
  Future<void> signOff(String draftId, String role) =>
      (db.update(db.handoffDrafts)..where((t) => t.id.equals(draftId))).write(
          HandoffDraftsCompanion(signedOffAt: Value(DateTime.now()), signedOffBy: Value(role)));
}
