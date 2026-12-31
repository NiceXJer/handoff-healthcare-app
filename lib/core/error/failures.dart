sealed class Failure {
  const Failure(this.message);
  final String message;
}
class NetworkFailure extends Failure { const NetworkFailure(super.message); }
class SchemaFailure extends Failure { const SchemaFailure(super.message); }
class CacheFailure extends Failure { const CacheFailure(super.message); }
