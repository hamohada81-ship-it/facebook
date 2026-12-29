import 'package:flutter/material.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  static const blue = Color(0xFF1877F2);
  final formKey = GlobalKey<FormState>();
  bool hidden = true;

  String? validateEmail(String? value) {
    final text = (value ?? '').trim();
    final email = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$');
    final mobile = RegExp(r'^\+?\d{8,15}$');
    return email.hasMatch(text) || mobile.hasMatch(text)
        ? null
        : 'Invalid Email';
  }

  String? validatePassword(String? value) {
    final text = value ?? '';
    if (text.length < 8) return 'Password should be at least 8 characters';
    if (!text.contains(RegExp('[A-Z]')))
      return 'Password should contain uppercase letters';
    if (!text.contains(RegExp('[a-z]')))
      return 'Password should contain lowercase letters';
    if (!text.contains(RegExp('[0-9]')))
      return 'Password should contain numbers';
    if (!text.contains(RegExp(r'[^A-Za-z0-9]'))) {
      return 'Password Should Contain Special Characters';
    }
    return null;
  }

  InputDecoration decoration(String hint, {Widget? suffix}) {
    return InputDecoration(
      hintText: hint,
      suffixIcon: suffix,
      filled: true,
      fillColor: const Color(0xFFEDF0F8),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.grey),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: blue),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.red),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    );
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 60),
                Center(
                  child: Image.asset(
                    'lib/assets/images/logo.png.jpg',
                    height: 80,
                  ),
                ),
                const SizedBox(height: 60),
                TextFormField(
                  keyboardType: TextInputType.emailAddress,
                  validator: validateEmail,
                  decoration: decoration('Mobile Number or Email address'),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  obscureText: hidden,
                  validator: validatePassword,
                  decoration: decoration(
                    'Password',
                    suffix: IconButton(
                      icon: Icon(
                        hidden ? Icons.visibility_off : Icons.visibility,
                      ),
                      onPressed: () => setState(() => hidden = !hidden),
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    if (formKey.currentState!.validate()) {
                      Navigator.pushReplacementNamed(context, 'home');
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue,
                    foregroundColor: Colors.white,
                    minimumSize: const Size.fromHeight(48),
                    shape: shape,
                  ),
                  child: const Text('Login'),
                ),
                TextButton(
                  onPressed: () {},
                  child: const Text(
                    'Forgotten Password ?',
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
                const SizedBox(height: 80),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: blue,
                    side: const BorderSide(color: blue),
                    minimumSize: const Size.fromHeight(48),
                    shape: shape,
                  ),
                  child: const Text('Create Account'),
                ),
                const SizedBox(height: 12),
                Center(
                  child: Image.asset(
                    'lib/assets/images/meta.png.jpg',
                    height: 20,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
