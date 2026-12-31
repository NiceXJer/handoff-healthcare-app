import '../../domain/entities/entities.dart';

/// Strict contract: exactly {sbar:{situation,background,assessment,
/// recommendation}, discrepancies:[string]}. Anything else is rejected.
AiResult parseAiResponse(Object? json) {
  bool text(Object? v) => v is String && v.trim().isNotEmpty;
  const keys = {'situation', 'background', 'assessment', 'recommendation'};
  if (json case {'sbar': final Map sbar, 'discrepancies': final List list}
      when (json as Map).length == 2 &&
          sbar.length == 4 &&
          keys.every((k) => text(sbar[k])) &&
          list.every(text)) {
    return AiResult({for (final k in keys) k: sbar[k] as String}, list.cast<String>());
  }
  throw const FormatException('AI response does not match the schema');
}
