import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:payments_tracker/data/services/auth_service.dart';
import 'package:provider/provider.dart';

AuthService useAuthService() {
  final context = useContext();
  return Provider.of<AuthService>(context);
}

User? useAppAuthUser() {
  final AuthService service = useAuthService();
  final stream = useMemoized(() => service.user);
  return useStream(stream).data;
}

User? useLatestAppAuthUser() {
  final AuthService service = useAuthService();
  final user = useMemoized(() => service.currentUser, [service.user]);
  return user;
}
