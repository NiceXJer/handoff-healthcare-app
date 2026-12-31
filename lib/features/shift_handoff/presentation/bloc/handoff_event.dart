part of 'handoff_bloc.dart';

sealed class HandoffEvent {}
class LoadHandoffDraft extends HandoffEvent {}
class StartNewHandoff extends HandoffEvent {}
class UpdateNoteText extends HandoffEvent { UpdateNoteText(this.text); final String text; }
class RunDiscrepancyCheckRequested extends HandoffEvent {}
class ResolveFlag extends HandoffEvent {
  ResolveFlag(this.flagId, this.status, [this.edit]);
  final String flagId;
  final FlagStatus status;
  final String? edit;
}
class SignOffSubmitted extends HandoffEvent { SignOffSubmitted(this.role); final String role; }
