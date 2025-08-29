part of 'auth_cubit.dart';

enum AuthRole {
  undefined,
  playerUnder18,
  player18OrOver,
  parent,
  coach,
  teamManager,
  umpire,
}

class AuthenticationState extends Equatable {
  const AuthenticationState({this.selectedRole = AuthRole.undefined});

  final AuthRole selectedRole;

  AuthenticationState copyWith({AuthRole? selectedRole}) =>
      AuthenticationState(selectedRole: selectedRole ?? this.selectedRole);

  @override
  List<Object> get props => [selectedRole];
}
