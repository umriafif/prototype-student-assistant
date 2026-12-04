import 'package:flutter/material.dart';

import 'signin_screen.dart';
import 'tool_menu_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<StatefulWidget> createState() => _SignUpScreen();
}

class _SignUpScreen extends State<SignUpScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _rpasswordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _rpasswordController.dispose();
    super.dispose();
  }

  void _toHomePage() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const ToolMenuScreen()),
      ((route) => false),
    );
  }

  void _backButton() {
    Navigator.of(context).maybePop();
  }

  void _signUp() {
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();
    String rpassword = _rpasswordController.text.trim();

    if (email.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Email cannot be empty.")));
      return;
    }

    if (password.isEmpty || rpassword.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Password cannot be empty.")));
      return;
    }

    if (rpassword != password) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Password do not match.")));
      return;
    }
    _toHomePage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: _backButton,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                  style: IconButton.styleFrom(
                    backgroundColor: const Color(0xFFF4F4F6),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Center(
                child: Image.asset(
                  'assets/logos/logo-app.png',
                  height: 85,
                  width: 85,
                ),
              ),

              const SizedBox(height: 16),

              const Text(
                'AI Student Assistant',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 4),

              const Text(
                'Sign Up',
                textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF8E8E93), fontSize: 15),
              ),

              const SizedBox(height: 6),

              Text('Email', style: TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 6),

              TextField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  hintText: 'Input your email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Text('Password', style: TextStyle(fontWeight: FontWeight.bold)),

              const SizedBox(height: 6),

              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Input your password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 16),
              Text(
                'Repeat Password',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 6),

              TextField(
                controller: _rpasswordController,
                obscureText: true,
                decoration: InputDecoration(
                  hintText: 'Repeat password',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _signUp,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1C1C1E),
                  foregroundColor: Colors.white,
                  minimumSize: const Size.fromHeight(50),
                ),
                child: const Text("Sign Up", style: TextStyle(fontSize: 16)),
              ),

              const SizedBox(height: 20),

              const Row(
                children: [
                  Expanded(child: Divider()),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text('OR', style: TextStyle(color: Colors.grey)),
                  ),
                  Expanded(child: Divider()),
                ],
              ),

              const SizedBox(height: 20),

              OutlinedButton.icon(
                onPressed: _toHomePage,
                label: const Text(
                  'Continue with Google',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
                icon: Image.asset(
                  'assets/icons/google-icon.png',
                  width: 28,
                  height: 28,
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
              ),

              const SizedBox(height: 12),

              OutlinedButton.icon(
                onPressed: _toHomePage,
                label: const Text(
                  'Continue with Facebook',
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
                icon: Image.asset(
                  'assets/icons/facebook-icon.png',
                  width: 32,
                  height: 32,
                ),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                ),
              ),

              const SizedBox(height: 12),

              OutlinedButton(
                onPressed: () => {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SignInScreen()),
                  ),
                },
                style: ElevatedButton.styleFrom(
                  foregroundColor: const Color(0xFF1C1C1E),
                  minimumSize: const Size.fromHeight(50),
                ),
                child: const Text('Sign In', style: TextStyle(fontSize: 16)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
