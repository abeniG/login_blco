import 'package:bloc_login_validation/bloc/auth_bloc.dart';
import 'package:bloc_login_validation/login_screen.dart';
import 'package:bloc_login_validation/widgets/gradient_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthInitial) {
            Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (context) => const LoginScreen(),
                ),
                (route) => false);
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is AuthSuccess) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(state.uid),
                  GradientButton(
                    onPressed: () => context.read<AuthBloc>().add(
                          AuthLogoutRequested(),
                        ),
                  )
                ],
              ),
            );
          }
          return const Center(child: Text('PLEAS LOGIN FIRST'));
        },
      ),
    );
  }
}
