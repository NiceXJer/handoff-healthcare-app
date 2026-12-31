import '../entities/entities.dart';
import '../repositories/handoff_repository.dart';
import 'rule_checks.dart';

class SignOffHandoff {
  SignOffHandoff(this.repo);
  final HandoffRepository repo;

  /// Returns why sign-off is blocked, or null on success.
  Future<String?> call(String patientId, String role) async {
    final draft = await repo.draft(patientId);
    if (draft.note.trim().isEmpty) return 'Write a note first.';
    final patient = await repo.summary(patientId);
    await repo.addFlags(draft, FlagSource.rule, ruleChecks(draft.note, patient));
    final flags = await repo.flags(draft.id);
    if (flags.any((f) => f.status == FlagStatus.pending)) return 'Resolve all flags first.';
    await repo.signOff(draft.id, role);
    return null;
  }
}
