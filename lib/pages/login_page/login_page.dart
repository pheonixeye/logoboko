import 'dart:async';

import 'package:email_validator/email_validator.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:logoboko/helpers/shell_function.dart';
import 'package:logoboko/providers/px_auth.dart';
import 'package:logoboko/utils/app_assets.dart';
import 'package:logoboko/widgets/central/central_loading.dart';
import 'package:provider/provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  late final TextEditingController emailController;
  late final TextEditingController passwordController;

  final ValueNotifier<bool> obscureText = ValueNotifier(true);
  final ValueNotifier<bool> rememberMe = ValueNotifier(false);

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    unawaited(context.read<PxAuth>().loginWithToken());
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          spacing: 4,
          children: [
            Image.asset(
              AppAssets.logo,
              width: 50,
              height: 50,
            ),
            const Text(
              'LogoBoko',
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24),
          child: Form(
            key: formKey,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: ListView(
                  scrollCacheExtent: const ScrollCacheExtent.pixels(1000),
                  children: [
                    const SizedBox(height: 100),
                    const Text(
                      'Secure Login',
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Enter Your Credentials To Access Your Clinical Records',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.normal,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 50),
                    ListTile(
                      title: const Padding(
                        padding: EdgeInsets.only(bottom: 8),
                        child: Text(
                          'Email Address',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Expanded(
                            child: TextFormField(
                              controller: emailController,
                              decoration: const InputDecoration(
                                hintText: 'e.g. test@example.com',
                                suffix: IconButton(
                                  iconSize: 16,
                                  onPressed: null,
                                  icon: Icon(
                                    Icons.remove_red_eye,
                                    color: Colors.transparent,
                                  ),
                                ),
                              ),
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Enter Email Address...';
                                }
                                if (!EmailValidator.validate(value)) {
                                  return 'Enter a Valid Email Address...';
                                }
                                return null;
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    ListTile(
                      title: const Padding(
                        padding: EdgeInsets.only(bottom: 8),
                        child: Text.rich(
                          TextSpan(
                            text: 'Password',
                          ),
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      subtitle: Row(
                        children: [
                          Expanded(
                            child: ValueListenableBuilder(
                              valueListenable: obscureText,
                              builder: (context, value, child) {
                                return TextFormField(
                                  controller: passwordController,
                                  decoration: InputDecoration(
                                    hintText: '********',
                                    suffix: IconButton(
                                      iconSize: 16,
                                      onPressed: () {
                                        obscureText.value = !obscureText.value;
                                      },
                                      icon: const Icon(Icons.remove_red_eye),
                                    ),
                                  ),
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return 'Enter Passowrd...';
                                    }
                                    return null;
                                  },
                                  obscureText: value,
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      children: [
                        const SizedBox(width: 8),
                        ValueListenableBuilder(
                          valueListenable: rememberMe,
                          builder: (context, value, child) {
                            return Checkbox(
                              value: value,
                              onChanged: (val) {
                                if (val != null) {
                                  rememberMe.value = val;
                                }
                              },
                            );
                          },
                        ),
                        const Text(
                          'Remember Me',
                        ),
                        const Spacer(),
                        TextButton(
                          onPressed: () async {},
                          child: const Text(
                            'Forgot Password ?',
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: ElevatedButton.icon(
                        onPressed: () async {
                          if (formKey.currentState != null &&
                              formKey.currentState!.validate()) {
                            final auth = context.read<PxAuth>();
                            await shellFunction(() async {
                              await auth.loginWithEmailAndPassword(
                                emailController.text,
                                passwordController.text,
                                rememberMe: rememberMe.value,
                              );
                            });
                          }
                        },
                        label: const Padding(
                          padding: EdgeInsets.all(8),
                          child: Text(
                            'Login',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        icon: context.read<PxAuth>().isLoading
                            ? const ButtonLoadingIndicatior()
                            : null,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
