import 'package:flutter/material.dart';
import 'package:handoff/features/shift_handoff/domain/entities/entities.dart';
import '../../../../core/theme/app_theme.dart';

class DiscrepancyCard extends StatelessWidget {
  const DiscrepancyCard({super.key, required this.flag, required this.onResolve});
  final DiscrepancyFlag flag;
  final void Function(FlagStatus, String?)? onResolve;

  Future<void> _edit(BuildContext context) async {
    var value = flag.edit ?? '';
    final text = await showDialog<String>(
      context: context,
      builder: (c) => AlertDialog(
        title: const Text('Clinician note'),
        content: TextFormField(initialValue: value, onChanged: (v) => value = v),
        actions: [TextButton(onPressed: () => Navigator.pop(c, value), child: const Text('Save'))],
      ),
    );
    if (text != null && text.trim().isNotEmpty) onResolve!(FlagStatus.edited, text.trim());
  }

  @override
  Widget build(BuildContext context) => Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
              color: flag.status == FlagStatus.pending ? AppColors.amber : AppColors.emerald),
        ),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('${flag.source.name.toUpperCase()} • ${flag.status.name}',
                style: Theme.of(context).textTheme.labelSmall),
            Text(flag.message),
            if (flag.edit != null) Text('Note: ${flag.edit}'),
            if (onResolve != null)
              Wrap(children: [
                TextButton(onPressed: () => onResolve!(FlagStatus.accepted, null), child: const Text('Accept')),
                TextButton(onPressed: () => _edit(context), child: const Text('Edit')),
                TextButton(onPressed: () => onResolve!(FlagStatus.dismissed, null), child: const Text('Dismiss')),
              ]),
          ]),
        ),
      );
}
