import 'package:flutter/material.dart';
import 'theater_screen.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF2B2B2F), Color(0xFF0B0B0E)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 36),
            child: Column(
              children: [
                const Text(
                  'Sign-up',
                  style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text("Let's get started", style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 28),

                _buildTextField(Icons.person_outline, 'Your Full Name'),
                const SizedBox(height: 12),
                _buildTextField(Icons.email_outlined, 'Email'),
                const SizedBox(height: 12),
                _buildTextField(Icons.lock_outline, 'Password', obscure: true),
                const SizedBox(height: 12),
                _buildTextField(Icons.lock_outline, 'Confirm Password', obscure: true),
                const SizedBox(height: 18),

                ElevatedButton(
                  onPressed: () {
                    // after register navigate to theater
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => const TheaterScreen()));
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3B3A5B),
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Register', style: TextStyle(fontSize: 18)),
                ),

                const SizedBox(height: 18),
                const Text("Don't have an account? Register here", style: TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(IconData icon, String hint, {bool obscure = false}) {
    return TextField(
      obscureText: obscure,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
      ),
    );
  }
}
