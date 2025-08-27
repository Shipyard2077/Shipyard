
import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

final authProvider = StateNotifierProvider<AuthProvider, User?>((ref) {
  return AuthProvider(ref);
});

class AuthProvider extends StateNotifier<User?> {
  final Ref _ref;
  late final StreamSubscription<AuthState> _authStateSubscription;

  AuthProvider(this._ref) : super(Supabase.instance.client.auth.currentUser) {
    _authStateSubscription =
        Supabase.instance.client.auth.onAuthStateChange.listen((data) {
      final Session? session = data.session;
      state = session?.user;
    });

    _ref.onDispose(() {
      _authStateSubscription.cancel();
    });
  }

  Future<void> signInWithGithub() async {
    await Supabase.instance.client.auth.signInWithOAuth(
      OAuthProvider.github,
      redirectTo: kIsWeb ? null : 'io.supabase.flutterquickstart://login-callback/',
    );
  }

  Future<void> signOut() async {
    await Supabase.instance.client.auth.signOut();
  }
}
