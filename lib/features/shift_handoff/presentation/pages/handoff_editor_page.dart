import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/handoff_bloc.dart';
import 'discrepancy_review_page.dart';

class HandoffEditorPage extends StatelessWidget {
  const HandoffEditorPage({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<HandoffBloc, HandoffState>(
        builder: (context, s) {
          final p = s.patient, d = s.draft;
          if (p == null || d == null) {
            return Scaffold(appBar: AppBar(), body: Center(child: Text(s.message ?? 'Loading…')));
          }
          final bloc = context.read<HandoffBloc>();
          return Scaffold(
            appBar: AppBar(title: Text(p.name)),
            body: ListView(padding: const EdgeInsets.all(16), children: [
              Text('Allergies: ${p.allergyText}\nMedications: ${p.medications.join(', ')}\n'
                  'Vitals: ${p.observations.join(', ')}\nOpen tasks: ${p.openTasks.join(', ')}'),
              const SizedBox(height: 16),
              TextFormField(
                key: ValueKey(d.id),
                
                initialValue: d.note,
                maxLines: 6,
                readOnly: d.signed || s.busy,
                decoration: const InputDecoration(labelText: 'Handoff note', border: OutlineInputBorder()),
                onChanged: (v) => bloc.add(UpdateNoteText(v)),
              ),
              if (d.signed) ...[
  Text('Signed off by ${d.signedOffBy}. This handoff is locked.'),
  OutlinedButton(
    onPressed: () => bloc.add(StartNewHandoff()),
    child: const Text('Start new handoff'),
  ),
],
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  if (!d.signed) bloc.add(RunDiscrepancyCheckRequested());
                  Navigator.push(context, MaterialPageRoute<void>(
                      builder: (_) => BlocProvider.value(value: bloc, child: const DiscrepancyReviewPage())));
                },
                child: const Text('Check and review'),
              ),
            ]),
          );
        },
      );
}
