import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../dashboard/dashboard_page.dart';
import '../../../providers/auth_provider.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  bool obscure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),

      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: const EdgeInsets.all(24),

            padding: const EdgeInsets.all(24),

            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(28),
            ),

            child: Form(
              key: _formKey,

              child: Column(
                children: [
                  const Icon(Icons.person, color: Colors.white, size: 50),

                  const SizedBox(height: 20),

                  TextFormField(
                    controller: emailController,

                    style: const TextStyle(color: Colors.white),

                    decoration: const InputDecoration(
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Informe o email';
                      }

                      if (!value.contains('@')) {
                        return 'Email inválido';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 15),

                  TextFormField(
                    controller: passwordController,

                    obscureText: obscure,

                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(
                      labelText: 'Senha',

                      prefixIcon: const Icon(Icons.lock),

                      suffixIcon: IconButton(
                        icon: Icon(
                          obscure ? Icons.visibility_off : Icons.visibility,
                        ),

                        onPressed: () {
                          setState(() {
                            obscure = !obscure;
                          });
                        },
                      ),
                    ),

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Informe a senha';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        final success = await context
                            .read<AuthProvider>()
                            .login(
                              emailController.text.trim(),

                              passwordController.text.trim(),
                            );

                        if (success) {
                          if (context.mounted) {
                            Navigator.pushReplacement(
                              context,

                              MaterialPageRoute(
                                builder: (_) => const DashboardPage(),
                              ),
                            );
                          }
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Email ou senha inválidos'),
                            ),
                          );
                        }
                      }
                    },

                    child: const Text('Entrar'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
