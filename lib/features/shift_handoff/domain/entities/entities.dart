enum SyncStatus { pending, synced, failed }
enum FlagStatus { pending, accepted, edited, dismissed }
enum FlagSource { rule, ai }

class PatientSummary {
  const PatientSummary({required this.id, required this.name, required this.allergies,
      required this.noKnownAllergy, required this.medications, required this.refused,
      required this.openTasks, required this.observations});
  final String id, name;
  final List<String> allergies, medications, refused, openTasks, observations;
  final bool noKnownAllergy;
  String get allergyText => allergies.isNotEmpty
      ? allergies.join(', ')
      : (noKnownAllergy ? 'No known allergies' : 'Not recorded');
}

class HandoffDraft {
  const HandoffDraft({required this.id, required this.note, required this.revision,
      required this.aiChecked, this.signedOffBy});
  final String id, note;
  final int revision;
  final bool aiChecked;
  final String? signedOffBy;
  bool get signed => signedOffBy != null;
}

class DiscrepancyFlag {
  const DiscrepancyFlag({required this.id, required this.message, required this.source,
      this.status = FlagStatus.pending, this.edit});
  final String id, message;
  final FlagSource source;
  final FlagStatus status;
  final String? edit;
}

class AiResult {
  const AiResult(this.sbar, this.discrepancies);
  final Map<String, String> sbar;
  final List<String> discrepancies;
}
