import 'package:drift/drift.dart';
import '../../../../core/database/app_database.dart';

class FhirLocalDatasource {
  FhirLocalDatasource(this.db);
  final AppDatabase db;

  Future<void> importBundle(Map<String, dynamic> bundle) => db.transaction(() async {
        for (final entry in bundle['entry'] as List) {
          await _save((entry as Map)['resource'] as Map<String, dynamic>);
        }
      });

  Future<void> _save(Map<String, dynamic> r) async {
    final id = r['id'] as String;
    String ref(String key) => ((r[key] as Map)['reference'] as String).split('/').last;
    String concept(String key) => (r[key] as Map)['text'] as String;
    Future<void> put<T extends Table, D>(TableInfo<T, D> t, Insertable<D> row) =>
        db.into(t).insertOnConflictUpdate(row);

    switch (r['resourceType']) {
      case 'Patient':
        await put(db.patients, PatientsCompanion.insert(id: id,
            name: (r['name'] as List).first['text'] as String,
            mrn: (r['identifier'] as List).first['value'] as String,
            birthDate: DateTime.parse(r['birthDate'] as String)));
      case 'Encounter':
        final place = ((r['location'] as List).first['location']['display'] as String).split('/');
        await put(db.encounters, EncountersCompanion.insert(id: id, patientId: ref('subject'),
            ward: place.first, bed: place.last,
            start: DateTime.parse(r['period']['start'] as String)));
      case 'AllergyIntolerance':
        final none = (r['code']['coding'] as List?)?.any((c) => c['code'] == '716186003') ?? false;
        await put(db.allergyIntolerances, AllergyIntolerancesCompanion.insert(id: id,
            patientId: ref('patient'), noKnownAllergy: Value(none),
            substance: Value(none ? null : concept('code'))));
      case 'MedicationRequest':
        await put(db.medicationRequests, MedicationRequestsCompanion.insert(id: id,
            patientId: ref('subject'), medication: concept('medicationCodeableConcept'),
            dosage: (r['dosageInstruction'] as List).first['text'] as String,
            status: r['status'] as String));
      case 'MedicationAdministration':
        await put(db.medicationAdministrations, MedicationAdministrationsCompanion.insert(id: id,
            patientId: ref('subject'), requestId: ref('request'), status: r['status'] as String,
            effective: DateTime.parse(r['effectiveDateTime'] as String)));
      case 'Observation':
        await put(db.observations, ObservationsCompanion.insert(id: id, patientId: ref('subject'),
            code: concept('code'), value: r['valueString'] as String,
            effective: DateTime.parse(r['effectiveDateTime'] as String)));
      case 'Task':
        await put(db.careTasks, CareTasksCompanion.insert(id: id, patientId: ref('for'),
            description: r['description'] as String, status: r['status'] as String));
    }
  }
}
