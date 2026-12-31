import '../../../../core/error/failures.dart';
import '../entities/entities.dart';
import '../repositories/handoff_repository.dart';
import 'rule_checks.dart';

class RunAiDiscrepancyCheck {
  RunAiDiscrepancyCheck(this.repo);
  final HandoffRepository repo;

  /// Rules run first, so they still work when the AI call fails.
  Future<({AiResult? ai, Failure? failure})> call(String patientId) async {
    final patient = await repo.summary(patientId);
    final draft = await repo.draft(patientId);
    await repo.addFlags(draft, FlagSource.rule, ruleChecks(draft.note, patient));
    try {
      final result = await repo.askAi(draft, patient);
      await repo.addFlags(draft, FlagSource.ai, result.discrepancies);
      await repo.markAiChecked(draft);
      return (ai: result, failure: null);
    } on FormatException catch (e) {
      return (ai: null, failure: SchemaFailure(e.message));
    } catch (_) {
      return (ai: null, failure: const NetworkFailure('AI unavailable. Continue manually.'));
    }
  }
}
