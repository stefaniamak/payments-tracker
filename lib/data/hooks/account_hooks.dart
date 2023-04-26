import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

import 'auth_hooks.dart';

class UseActivateAccountState {
  final Object? error;
  final bool isLoading;
  final VoidCallback login;
  final VoidCallback createAccount;

  final TextEditingController emailTextController;
  final TextEditingController passwordTextController;

  UseActivateAccountState({
    required this.error,
    required this.isLoading,
    required this.login,
    required this.createAccount,
    required this.emailTextController,
    required this.passwordTextController,
  });
}

UseActivateAccountState useLoginState() {
  final authService = useAuthService();
  final context = useContext();

  final isLoading$ = useState(false);
  final error$ = useState<Object?>(null);

  final emailTextController = useTextEditingController();
  final passwordTextController = useTextEditingController();

  final login = useCallback(() async {
    isLoading$.value = true;

    await authService
        .login(emailTextController.text, passwordTextController.text)
        .onError((error, stackTrace) {
      error$.value = error;
      isLoading$.value = false;
      log('error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to log in. Please try again.')),
      );
      // authService.logout();
    });
    isLoading$.value = false;
  }, []);

  final createAccount = useCallback(() async {
    isLoading$.value = true;

    await authService
        .createAccount('stefaniamakk@gmail.com',
            '123456') //(emailTextController.text, passwordTextController.text)
        .onError((error, stackTrace) {
      error$.value = error;
      isLoading$.value = false;
      log('error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Failed to Create account. Please try again.')),
      );
    });
    isLoading$.value = false;
  }, []);

  return UseActivateAccountState(
    error: error$.value,
    isLoading: isLoading$.value,
    login: login,
    createAccount: createAccount,
    emailTextController: emailTextController,
    passwordTextController: passwordTextController,
  );
}
