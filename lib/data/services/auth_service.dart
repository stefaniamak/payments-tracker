import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:rxdart/rxdart.dart';

class AuthService {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;

  AuthService._internal() {
    _currentUser$ = BehaviorSubject<User?>.seeded(_auth.currentUser);
    _authStateSubscription = _auth.authStateChanges().listen((User? user) {
      _currentUser$.add(user);
    });
  }

  final FirebaseAuth _auth = FirebaseAuth.instance;
  late final BehaviorSubject<User?> _currentUser$;
  late final StreamSubscription _authStateSubscription;

  Stream<User?> get user => _currentUser$;
  User? get currentUser => _currentUser$.value;

  Future<void> login(String email, String password) async {
    final UserCredential credential =
        await FirebaseAuth.instance.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> createAccount(String email, String password) async {
    final credential =
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }
}
