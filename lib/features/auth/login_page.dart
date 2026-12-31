import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_cubit.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _id = TextEditingController();
  final _password = TextEditingController();
  bool _hidden = true;

  @override
  void dispose() {
    _id.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() => context.read<AuthCubit>().login(_id.text, _password.text);

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AuthCubit>().state;
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Icon(Icons.local_hospital, size: 64, color: theme.colorScheme.primary),
                  const SizedBox(height: 8),
                  Text('Shift-Handoff Companion',
                      textAlign: TextAlign.center, style: theme.textTheme.titleLarge),
                  const Text('Demo • synthetic data only', textAlign: TextAlign.center),
                  const SizedBox(height: 24),
                  TextField(
                    controller: _id,
                    textInputAction: TextInputAction.next,
                    decoration: const InputDecoration(labelText: 'Staff ID'),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _password,
                    obscureText: _hidden,
                    onSubmitted: (_) => _submit(),
                    decoration: InputDecoration(
                      labelText: 'Password',
                      suffixIcon: IconButton(
                        tooltip: _hidden ? 'Show password' : 'Hide password',
                        icon: Icon(_hidden ? Icons.visibility : Icons.visibility_off),
                        onPressed: () => setState(() => _hidden = !_hidden),
                      ),
                    ),
                  ),
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(state.offline ? 'Offline mode' : 'Online mode'),
                    value: !state.offline,
                    onChanged: (online) => context.read<AuthCubit>().setOffline(!online),
                  ),
                  if (state.error != null)
                    Text(state.error!, style: TextStyle(color: theme.colorScheme.error)),
                  const SizedBox(height: 12),
                  FilledButton(onPressed: _submit, child: const Text('Sign in')),
                  const SizedBox(height: 16),
                  const Text('Demo IDs: N001, N002, D001 • Password: 1234',
                      textAlign: TextAlign.center),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
