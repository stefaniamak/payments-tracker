import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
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
        .onError((FirebaseAuthException error, stackTrace) {
      error$.value = error;
      isLoading$.value = false;
      log('error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to log in. ${error.message}')),
      );
      // authService.logout();
    });
    isLoading$.value = false;
  }, []);

  final createAccount = useCallback(() async {
    isLoading$.value = true;

    await authService
        .createAccount(emailTextController.text, passwordTextController.text)
        .onError((FirebaseAuthException error, stackTrace) {
      error$.value = error;
      isLoading$.value = false;
      log('error: $error');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to Create account. ${error.message}')),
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
