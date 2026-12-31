import '../entities/entities.dart';

/// Offline keyword checks. They miss negation and synonyms: a demo, not safety.
List<String> ruleChecks(String note, PatientSummary p) {
  final n = note.toLowerCase();
  return [
    if (RegExp('allerg|rash').hasMatch(n) && p.allergies.isEmpty)
      'Note mentions an allergy or rash; record says: ${p.allergyText}.',
    for (final m in p.refused)
      if (n.contains(m.toLowerCase()) && n.contains('given'))
        'Note says $m was given; record says not done.',
    if (n.contains('nothing pending'))
      for (final t in p.openTasks) 'Note says nothing pending; open task: $t.',
  ];
}
