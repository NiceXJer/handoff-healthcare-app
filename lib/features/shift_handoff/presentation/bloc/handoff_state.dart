part of 'handoff_bloc.dart';

class HandoffState {
  const HandoffState({this.patient, this.draft, this.flags = const [],
      this.ai, this.busy = false, this.message});
  final PatientSummary? patient;
  final HandoffDraft? draft;
  final List<DiscrepancyFlag> flags;
  final AiResult? ai;
  final bool busy;
  final String? message;
}
