
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shipyard/providers/auth_provider.dart';

class GithubLoginButton extends ConsumerWidget {
  const GithubLoginButton({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ElevatedButton(
      onPressed: () {
        ref.read(authProvider.notifier).signInWithGithub();
      },
      child: const Text('Login with Github'),
    );
  }
}
