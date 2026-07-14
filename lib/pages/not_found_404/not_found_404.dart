import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:logoboko/router/router.dart';

class NotFound404Page extends StatelessWidget {
  const NotFound404Page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.network(
                  'https://media.giphy.com/media/v1.Y2lkPTc5MGI3NjExazY1bXQycHFuaG4wNG8zd3NjMnp3cGdkMTA2cmhyYm10M28wbDRhdiZlcD12MV9naWZzX3NlYXJjaCZjdD1n/YyKPbc5OOTSQE/giphy.gif',
                  height: 300,
                ),
                const SizedBox(height: 24),
                const Text(
                  "Looks like you're lost",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'The page you are looking for is unavailable or expired.',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 28),
                FilledButton(
                  onPressed: () =>
                      GoRouter.of(context).goNamed(AppRouter.loginPage),
                  child: const Text('Return to Safety'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
