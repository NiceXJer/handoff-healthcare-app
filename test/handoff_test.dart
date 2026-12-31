import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handoff/core/database/app_database.dart';
import 'package:handoff/core/error/failures.dart';
import 'package:handoff/features/shift_handoff/data/datasources/ai_proxy_datasource.dart';
import 'package:handoff/features/shift_handoff/data/repositories/handoff_repository_impl.dart';
import 'package:handoff/features/shift_handoff/domain/entities/entities.dart';
import 'package:handoff/features/shift_handoff/domain/usecases/run_ai_discrepancy_check.dart';
import 'package:handoff/features/shift_handoff/domain/usecases/sign_off_handoff.dart';

class BadAi extends AiProxyDatasource {
  BadAi() : super(Dio());
  @override
  Future<Object?> check(String note, PatientSummary p) async => {'oops': 1};
}

void main() {
  test('offline save, bad AI output, and sign-off guard', () async {
    final db = AppDatabase(NativeDatabase.memory());
    addTearDown(db.close);
    await db.into(db.patients).insert(PatientsCompanion.insert(
        id: 'p', name: 'Test', mrn: 'M', birthDate: DateTime(1970)));
    final repo = HandoffRepositoryImpl(db, BadAi());

    await repo.saveNote('p', 'Rash last year');
    expect((await db.select(db.handoffDrafts).getSingle()).syncStatus, SyncStatus.pending);

    final result = await RunAiDiscrepancyCheck(repo)('p');
    expect(result.failure, isA<SchemaFailure>());
    expect(await SignOffHandoff(repo)('p', 'nurse'), isNotNull);

    final flag = (await repo.flags('d-p')).single;
    await repo.resolve(flag.id, FlagStatus.accepted, null);
    expect(await SignOffHandoff(repo)('p', 'nurse'), isNull);
  });
}
