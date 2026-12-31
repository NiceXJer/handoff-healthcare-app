import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/di/injector.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/auth_cubit.dart';
import 'features/auth/login_page.dart';
import 'features/patient_list/patient_list_page.dart';
import 'features/shift_handoff/data/datasources/fhir_local_datasource.dart';
import 'features/shift_handoff/data/datasources/fhir_remote_datasource.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  await FhirLocalDatasource(sl()).importBundle(await FhirRemoteDatasource().fetchBundle());
  runApp(BlocProvider(
    create: (_) => AuthCubit(),
    child: MaterialApp(
      theme: buildAppTheme(),
      home: BlocBuilder<AuthCubit, AuthState>(
        builder: (_, state) =>
            state.user == null ? const LoginPage() : const PatientListPage(),
      ),
    ),
  ));
}
