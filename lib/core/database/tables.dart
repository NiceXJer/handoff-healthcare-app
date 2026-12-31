import 'package:drift/drift.dart';
import '../../features/shift_handoff/domain/entities/entities.dart';


/// Shared text primary key (mirrors FHIR resource ids).
mixin FhirId on Table {
  TextColumn get id => text()();
  @override
  Set<Column> get primaryKey => {id};
}

/// Resources that belong to a patient.
mixin PatientOwned on Table {
  TextColumn get patientId => text().references(Patients, #id)();
}

class Patients extends Table with FhirId {
  TextColumn get name => text()();
  TextColumn get mrn => text()();
  DateTimeColumn get birthDate => dateTime()();
}

class Encounters extends Table with FhirId, PatientOwned {
  TextColumn get ward => text()();
  TextColumn get bed => text()();
  DateTimeColumn get start => dateTime()();
}

/// No rows = "not recorded". "No known allergies" is an explicit row.
class AllergyIntolerances extends Table with FhirId, PatientOwned {
  TextColumn get substance => text().nullable()();
  BoolColumn get noKnownAllergy =>
      boolean().withDefault(const Constant(false))();
}

class MedicationRequests extends Table with FhirId, PatientOwned {
  TextColumn get medication => text()();
  TextColumn get dosage => text()();
  TextColumn get status => text()(); // active, stopped, on-hold
}

class MedicationAdministrations extends Table with FhirId, PatientOwned {
  TextColumn get requestId => text().references(MedicationRequests, #id)();
  TextColumn get status => text()(); // completed, not-done
  TextColumn get reason => text().nullable()();
  DateTimeColumn get effective => dateTime()();
}

class Observations extends Table with FhirId, PatientOwned {
  TextColumn get code => text()();
  TextColumn get value => text()();
  DateTimeColumn get effective => dateTime()();
}

class CareTasks extends Table with FhirId, PatientOwned {
  TextColumn get description => text()();
  TextColumn get status => text()(); // requested, completed
}

@DataClassName('DraftRow')
class HandoffDrafts extends Table with FhirId, PatientOwned {
  TextColumn get note => text()();
  /// Increase on every note edit, so old AI results can be discarded.
  IntColumn get noteRevision => integer().withDefault(const Constant(1))();
  /// Null = this handoff has not been AI-checked.
  IntColumn get aiCheckedRevision => integer().nullable()();
  TextColumn get syncStatus =>
      textEnum<SyncStatus>().withDefault(Constant(SyncStatus.pending.name))();
  DateTimeColumn get signedOffAt => dateTime().nullable()();
  TextColumn get signedOffBy => text().nullable()();
}

@DataClassName('FlagRow')
class DiscrepancyFlags extends Table with FhirId {
  TextColumn get draftId => text().references(HandoffDrafts, #id)();
  IntColumn get noteRevision => integer()();
  TextColumn get source => textEnum<FlagSource>()();
  TextColumn get message => text()();
  TextColumn get status =>
      textEnum<FlagStatus>().withDefault(Constant(FlagStatus.pending.name))();
  TextColumn get clinicianEdit => text().nullable()();
}
