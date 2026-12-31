import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:handoff/features/auth/auth_cubit.dart';
import '../bloc/handoff_bloc.dart';
import '../widgets/discrepancy_card.dart';

class DiscrepancyReviewPage extends StatelessWidget {
  const DiscrepancyReviewPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Review')),
        body: BlocBuilder<HandoffBloc, HandoffState>(builder: (context, s) {
          final d = s.draft;
          if (s.busy || d == null) return const Center(child: CircularProgressIndicator());
          final bloc = context.read<HandoffBloc>();
          return ListView(padding: const EdgeInsets.all(16), children: [
            if (s.message != null) Text(s.message!),
            Text(d.aiChecked ? 'AI-checked' : 'Not AI-checked'),
            if (s.ai != null)
              for (final e in s.ai!.sbar.entries) Text('${e.key}: ${e.value}'),
            if (s.flags.isEmpty) const Text('No flags found. This does not prove the note is correct.'),
            for (final f in s.flags)
              DiscrepancyCard(
                flag: f,
                onResolve: d.signed ? null : (st, edit) => bloc.add(ResolveFlag(f.id, st, edit)),
              ),
            FilledButton(
              onPressed: d.signed ? null : () => bloc.add(SignOffSubmitted(context.read<AuthCubit>().state.user?.name ?? 'Unknown')),
              child: Text(d.signed ? 'Signed off by ${d.signedOffBy} (not synced)' : 'Sign off'),
            ),
          ]);
        }),
      );
}
