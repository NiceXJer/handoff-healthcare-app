import '../entities/entities.dart';

abstract interface class HandoffRepository {
  Future<PatientSummary> summary(String patientId);
  Future<HandoffDraft> draft(String patientId);
  Future<void> startNewHandoff(String patientId);
  Future<void> saveNote(String patientId, String note);
  Future<List<DiscrepancyFlag>> flags(String draftId);
  Future<void> addFlags(
      HandoffDraft draft, FlagSource source, List<String> messages);
  Future<void> resolve(String flagId, FlagStatus status, String? edit);
  Future<AiResult> askAi(HandoffDraft draft, PatientSummary patient);
  Future<void> markAiChecked(HandoffDraft draft);
  Future<void> signOff(String draftId, String role);
}