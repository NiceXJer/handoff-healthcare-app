import 'dart:async';
import 'package:drift/drift.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/database/app_database.dart';
import '../../core/di/injector.dart';
import '../../core/theme/app_theme.dart';
import '../auth/auth_cubit.dart';
import '../shift_handoff/domain/entities/entities.dart';
import '../shift_handoff/presentation/bloc/handoff_bloc.dart';
import '../shift_handoff/presentation/pages/handoff_editor_page.dart';

const _assigned = {
  'N001': {'p1', 'p2'},
  'N002': {'p3'},
  'D001': {'p1', 'p2', 'p3'},
};

enum HandoffStatus {
  noNote('No note', AppColors.primary),
  pending('Pending handoff', AppColors.primary),
  needsReview('Needs review', AppColors.amber),
  signedOff('Signed off', AppColors.emerald);

  const HandoffStatus(this.label, this.color);
  final String label;
  final Color color;
}

typedef PatientRow = ({Patient patient, HandoffStatus status});

class PatientListCubit extends Cubit<List<PatientRow>> {
  PatientListCubit(AppDatabase db) : super(const []) {
    final query = db.select(db.patients).join([
      leftOuterJoin(db.handoffDrafts,
          db.handoffDrafts.patientId.equalsExp(db.patients.id)),
      leftOuterJoin(
          db.discrepancyFlags,
          db.discrepancyFlags.draftId.equalsExp(db.handoffDrafts.id) & db.discrepancyFlags.status.equalsValue(FlagStatus.pending)),
    ])
      ..orderBy([
        OrderingTerm(expression: db.patients.name),
        OrderingTerm(
            expression: const CustomExpression<int>('handoff_drafts.rowid')),
      ]);

    _sub = query.watch().listen((rows) {
      final latest = <String, PatientRow>{};
      for (final r in rows) {
        final patient = r.readTable(db.patients);
        final draft = r.readTableOrNull(db.handoffDrafts);
        final hasOpenFlag = r.readTableOrNull(db.discrepancyFlags) != null;
        latest[patient.id] = (
          patient: patient,
          status: draft?.signedOffBy != null
              ? HandoffStatus.signedOff
              : hasOpenFlag
                  ? HandoffStatus.needsReview
                  : (draft?.note.trim().isNotEmpty ?? false)
                      ? HandoffStatus.pending
                      : HandoffStatus.noNote,
        );
      }
      emit(latest.values.toList());
    });
  }
  late final StreamSubscription<Object?> _sub;

  @override
  Future<void> close() async {
    await _sub.cancel();
    return super.close();
  }
}

class PatientListPage extends StatefulWidget {
  const PatientListPage({super.key});

  @override
  State<PatientListPage> createState() => _PatientListPageState();
}

class _PatientListPageState extends State<PatientListPage> {
  String _query = '';
  bool _mineOnly = true;
  HandoffStatus? _filter;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthCubit>().state;
    final user = auth.user;
    final mine = _assigned[user?.id] ?? const <String>{};

    return Scaffold(
      appBar: AppBar(title: const Text('Patients'), actions: [
        Text(auth.offline ? 'Offline' : 'Online'),
        IconButton(
          tooltip: 'Logout',
          icon: const Icon(Icons.logout),
          onPressed: context.read<AuthCubit>().logout,
        ),
      ]),
      body: BlocProvider(
        create: (_) => PatientListCubit(sl()),
        child: BlocBuilder<PatientListCubit, List<PatientRow>>(
          builder: (context, rows) {
            final q = _query.trim().toLowerCase();
            final scoped = rows
                .where((r) => !_mineOnly || mine.contains(r.patient.id))
                .toList();
            final visible = scoped.where((r) =>
                (_filter == null || r.status == _filter) &&
                (r.patient.name.toLowerCase().contains(q) ||
                    r.patient.mrn.toLowerCase().contains(q)));
            int count(HandoffStatus s) =>
                scoped.where((r) => r.status == s).length;

            return ListView(padding: const EdgeInsets.all(16), children: [
              Text(user?.name ?? '',
                  style: Theme.of(context).textTheme.titleLarge),
              SwitchListTile(
                title: const Text('My patients only'),
                value: _mineOnly,
                onChanged: (v) => setState(() => _mineOnly = v),
              ),
              TextField(
                decoration: const InputDecoration(
                    hintText: 'Search name or MRN',
                    prefixIcon: Icon(Icons.search)),
                onChanged: (v) => setState(() => _query = v),
              ),
              const SizedBox(height: 8),
              Wrap(spacing: 8, children: [
                for (final s in [
                  HandoffStatus.needsReview,
                  HandoffStatus.pending,
                  HandoffStatus.signedOff,
                ])
                  FilterChip(
                    label: Text('${s.label} (${count(s)})'),
                    selected: _filter == s,
                    onSelected: (on) =>
                        setState(() => _filter = on ? s : null),
                  ),
              ]),
              const SizedBox(height: 8),
              if (visible.isEmpty) const Text('No patients found.'),
              for (final r in visible)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ListTile(
                    title: Text(r.patient.name),
                    subtitle: Text(r.patient.mrn),
                    trailing: Text(r.status.label,
                        style: TextStyle(color: r.status.color)),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (_) => BlocProvider(
                          create: (_) => HandoffBloc(sl(), r.patient.id)
                            ..add(LoadHandoffDraft()),
                          child: const HandoffEditorPage(),
                        ),
                      ),
                    ),
                  ),
                ),
            ]);
          },
        ),
      ),
    );
  }
}