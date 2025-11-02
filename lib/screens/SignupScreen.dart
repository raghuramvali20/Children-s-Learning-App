import 'package:flutter/material.dart';
import 'package:learner_app_v1/services/UserService.dart';
import 'LoginScreen.dart';
import 'HomeScreen.dart';

class SignupScreen extends StatefulWidget {
  static const routeName = '/signup';
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _loading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final username = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    // Register user (email is now the key)
    final success = await UserService.registerUser(username, email, password);

    setState(() => _loading = false);

    if (!success) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Email already exists')),
      );
      return;
    }

    // Save last logged-in user using email
    await UserService.setLastLoggedIn(email);

    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(
      HomeScreen.routeName,
      arguments: email,
    );
  }

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Enter your email';
    final value = v.trim();
    final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
    if (!emailRegex.hasMatch(value)) return 'Enter a valid email';
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final fredokaHeading = theme.textTheme.titleLarge ??
        const TextStyle(fontSize: 18, fontWeight: FontWeight.w600);
    final fredokaBody =
        theme.textTheme.bodyMedium ?? const TextStyle(fontSize: 14);
    final fredokaButton = theme.textTheme.labelLarge ??
        const TextStyle(fontSize: 14, fontWeight: FontWeight.w600);
    final inputDecoration = InputDecoration(
      border: const OutlineInputBorder(),
      contentPadding:
          const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
    );

    return Scaffold(
      appBar: AppBar(title: Text('Sign Up', style: theme.appBarTheme.titleTextStyle)),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 480),
            child: Card(
              elevation: 6,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(Icons.app_registration,
                          size: 64, color: theme.colorScheme.primary),
                      const SizedBox(height: 12),
                      Text('Create account',
                          style: fredokaHeading, textAlign: TextAlign.center),
                      const SizedBox(height: 18),
                      TextFormField(
                        controller: _nameController,
                        style: fredokaBody,
                        decoration: inputDecoration.copyWith(
                            labelText: 'Name',
                            labelStyle: fredokaBody,
                            hintStyle: fredokaBody),
                        validator: (value) => (value == null || value.trim().isEmpty)
                            ? 'Enter your name'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _emailController,
                        style: fredokaBody,
                        decoration: inputDecoration.copyWith(
                            labelText: 'Email',
                            labelStyle: fredokaBody,
                            hintStyle: fredokaBody),
                        validator: _validateEmail,
                      ),
                      const SizedBox(height: 8),
                      TextFormField(
                        controller: _passwordController,
                        style: fredokaBody,
                        decoration: inputDecoration.copyWith(
                            labelText: 'Password',
                            labelStyle: fredokaBody,
                            hintStyle: fredokaBody),
                        obscureText: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Enter password';
                          if (value.length < 6) return 'Password must be at least 6 characters';
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text('Already have an Account?', style: fredokaBody),
                          TextButton(
                            onPressed: () {
                              Navigator.of(context)
                                  .pushReplacementNamed(LoginScreen.routeName);
                            },
                            style:
                                TextButton.styleFrom(textStyle: fredokaButton),
                            child: const Text("Login"),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: _loading ? null : _signup,
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Colors.blue,
                          textStyle: fredokaButton,
                        ),
                        child: _loading
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                ))
                            : const Text('Sign Up',
                                style: TextStyle(color: Colors.white)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
