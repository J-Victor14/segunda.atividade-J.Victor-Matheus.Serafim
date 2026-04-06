import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TinderLoginScreen(),
    );
  }
}

class TinderLoginScreen extends StatelessWidget {
  const TinderLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF6A6A),
              Color(0xFFFF5E62),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const SizedBox(height: 20),

              // Logo
              SizedBox(
                width: 80,
                height: 80,
                child: Image.asset('assets/imagens/logotinder.png'),

              ),
//    
              
              // Parte inferior
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  children: [
                    const Text(
                      "By tapping Create Account or Sign In, you agree to our Terms. Learn how we process your data in our Privacy Policy and Cookies Policy.",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 20),

                    // Botões
                    buildButton(
                      icon: Icons.apple,
                      text: "SIGN IN APPLE",
                    ),
                    const SizedBox(height: 10),

                    buildButton(
                      icon: Icons.facebook,
                      text: "SIGN IN WITH FACEBOOK",
                    ),
                    const SizedBox(height: 10),

                    buildButton(
                      icon: Icons.message,
                      text: "SIGN IN WITH PHONE NUMBER",
                    ),

                    const SizedBox(height: 15),

                    const Text(
                      "Trouble Signing In?",
                      style: TextStyle(color: Colors.white),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildButton({required IconData icon, required String text}) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.white),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        padding: const EdgeInsets.symmetric(vertical: 15),
      ),
      onPressed: () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 10),
          Text(
            text,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}