import 'dart:async';

import 'package:bloc_login_validation/logger/app_logger.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc() : super(AuthInitial()) {
    on<AuthLoginRequested>(authLoginRequested);
    on<AuthLogoutRequested>(authLogoutRequested);
  }

  @override
  void onChange(Change<AuthState> change) {
    super.onChange(change);
    AppLogger.log('$change');
  }

  void onTransition(Transition<AuthEvent, AuthState> transition) {
    super.onTransition(transition);
    AppLogger.log("$transition");
  }

  FutureOr<void> authLoginRequested(
      AuthLoginRequested event, Emitter<AuthState> emit) async {
    final email = event.email;
    final password = event.password;
    emit(AuthLoading());
    try {
      if (password.length < 6) {
        emit(
          AuthFailure(error: 'Password cant be less than 6 '),
        );
        return;
      }

      await Future.delayed(const Duration(seconds: 3), () {
        return emit(AuthSuccess(uid: '$email -$password'));
      });
    } catch (e) {
      return emit(AuthFailure(error: e.toString()));
    }
  }

  FutureOr<void> authLogoutRequested(
      AuthLogoutRequested event, Emitter<AuthState> emit) async {
    try {
      emit(AuthLoading());
      await Future.delayed(const Duration(seconds: 3), () {
        return emit(
          AuthInitial(),
        );
      });
    } catch (e) {
      emit(
        AuthFailure(
          error: e.toString(),
        ),
      );
    }
  }
}
