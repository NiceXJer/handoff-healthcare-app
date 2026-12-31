import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/entities.dart';
import '../../domain/repositories/handoff_repository.dart';
import '../../domain/usecases/run_ai_discrepancy_check.dart';
import '../../domain/usecases/sign_off_handoff.dart';
part 'handoff_event.dart';
part 'handoff_state.dart';

class HandoffBloc extends Bloc<HandoffEvent, HandoffState> {
  HandoffBloc(this.repo, this.patientId) : super(const HandoffState()) {
    // One handler, processed in order, so saves and sign-off cannot race.
    on<HandoffEvent>(_handle, transformer: (events, mapper) => events.asyncExpand(mapper));
  }
  final HandoffRepository repo;
  final String patientId;

  Future<void> _handle(HandoffEvent event, Emitter<HandoffState> emit) async {
    var ai = state.ai;
    String? message;
    try {
      switch (event) {
        case StartNewHandoff():
         await repo.startNewHandoff(patientId);
        ai = null;
        case LoadHandoffDraft():
          break;
        case UpdateNoteText(:final text):
          await repo.saveNote(patientId, text);
          ai = null;
        case RunDiscrepancyCheckRequested():
          emit(HandoffState(patient: state.patient, draft: state.draft, flags: state.flags, busy: true));
          final result = await RunAiDiscrepancyCheck(repo)(patientId);
          ai = result.ai;
          message = result.failure?.message;
        case ResolveFlag(:final flagId, :final status, :final edit):
          if (!(state.draft?.signed ?? true)) await repo.resolve(flagId, status, edit);
        case SignOffSubmitted(:final role):
          message = await SignOffHandoff(repo)(patientId, role);
        
      }
      final draft = await repo.draft(patientId);
      emit(HandoffState(patient: await repo.summary(patientId), draft: draft,
          flags: await repo.flags(draft.id), ai: ai, message: message));
    } catch (_) {
      emit(HandoffState(patient: state.patient, draft: state.draft, flags: state.flags,
          message: 'Local database error.'));
    }
  }
}
