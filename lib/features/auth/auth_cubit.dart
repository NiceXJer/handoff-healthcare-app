import 'package:flutter_bloc/flutter_bloc.dart';

enum Role { nurse, doctor }

class StaffUser {
  const StaffUser(this.id, this.name, this.role);
  final String id, name;
  final Role role;
}

/// Demo accounts only. Real logins must be verified by a server.
const _accounts = {
  'N001': StaffUser('N001', 'Demo Nurse One', Role.nurse),
  'N002': StaffUser('N002', 'Demo Nurse Two', Role.nurse),
  'D001': StaffUser('D001', 'Demo Doctor', Role.doctor),
};
const _demoPassword = '1234';

class AuthState {
  const AuthState({this.user, this.offline = false, this.error});
  final StaffUser? user;
  final bool offline;
  final String? error;
}

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(const AuthState());

  void setOffline(bool value) =>
      emit(AuthState(user: state.user, offline: value));

  void login(String id, String password) {
    final user = _accounts[id.trim().toUpperCase()];
    emit(user != null && password == _demoPassword
        ? AuthState(user: user, offline: state.offline)
        : AuthState(offline: state.offline, error: 'Wrong staff ID or password.'));
  }

  void logout() => emit(AuthState(offline: state.offline));
}
