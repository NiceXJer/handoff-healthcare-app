import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import '../../features/shift_handoff/domain/entities/entities.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  Patients,
  Encounters,
  AllergyIntolerances,
  MedicationRequests,
  MedicationAdministrations,
  Observations,
  CareTasks,
  HandoffDrafts,
  DiscrepancyFlags,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
      : super(executor ?? driftDatabase(name: 'handoff'));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (_) => customStatement('PRAGMA foreign_keys = ON'),
      );

  Stream<List<Patient>> watchPatients() =>
      (select(patients)..orderBy([(p) => OrderingTerm(expression: p.name)]))
          .watch();
}
