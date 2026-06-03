import '../auth/login_page.dart';
import '../auth/register_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              Container(
                height: 110,

                width: 110,

                decoration: BoxDecoration(
                  color: Colors.black,

                  borderRadius: BorderRadius.circular(28),
                ),

                child: const Icon(
                  Icons.analytics,

                  color: Colors.white,

                  size: 60,
                ),
              ),

              const SizedBox(height: 30),

              Text(
                'Duck Safe',

                textAlign: TextAlign.center,

                style: GoogleFonts.poppins(
                  fontSize: 30,

                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Organizador Financeiro',

                textAlign: TextAlign.center,

                style: GoogleFonts.poppins(color: Colors.black54),
              ),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (_) => const LoginPage()),
                  );
                },

                child: const Text('Entrar'),
              ),

              const SizedBox(height: 15),

              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 55),

                  side: const BorderSide(color: Colors.black),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),

                onPressed: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (_) => const RegisterPage()),
                  );
                },

                child: const Text(
                  'Criar Conta',

                  style: TextStyle(color: Colors.black),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
