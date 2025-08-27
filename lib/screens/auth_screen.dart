
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shipyard/providers/auth_provider.dart';
import 'package:shipyard/screens/home_screen.dart';
import 'package:shipyard/widgets/github_login_button.dart';

class AuthScreen extends ConsumerWidget {
  const AuthScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Auth Screen'),
      ),
      body: Center(
        child: user == null
            ? const GithubLoginButton()
            : const HomeScreen(),
      ),
    );
  }
}
