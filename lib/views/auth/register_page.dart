import 'package:flutter/material.dart';

import '../../../models/user_model.dart';
import '../../../repositories/auth_repository.dart';

class RegisterPage extends StatefulWidget {

  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() =>
      _RegisterPageState();
}

class _RegisterPageState
    extends State<RegisterPage> {

  final _formKey =
      GlobalKey<FormState>();

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  bool obscure = true;

  bool isLoading = false;

  @override
  void dispose() {

    nameController.dispose();

    emailController.dispose();

    passwordController.dispose();

    super.dispose();
  }

  Future<void> register() async {

    print('BOTÃO FUNCIONOU');

    if (!_formKey.currentState!
        .validate()) {

      return;
    }

    setState(() {
      isLoading = true;
    });

    try {

      final user = UserModel(

        name:
            nameController.text.trim(),

        email:
            emailController.text.trim(),

        password:
            passwordController.text.trim(),
      );

      print('CRIANDO USUÁRIO');

      await AuthRepository()
          .register(user);

      print('USUÁRIO SALVO');

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            'Conta criada com sucesso!',
          ),
        ),
      );

      Navigator.pop(context);

    } catch (e) {

      print(e);

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(
            'Erro ao cadastrar: $e',
          ),
        ),
      );

    } finally {

      if (mounted) {

        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          'Criar Conta',
        ),
      ),

      body: Center(

        child: SingleChildScrollView(

          child: Container(

            margin:
                const EdgeInsets.all(24),

            padding:
                const EdgeInsets.all(24),

            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius:
                  BorderRadius.circular(28),
            ),

            child: Form(

              key: _formKey,

              child: Column(

                children: [

                  const Icon(
                    Icons.person_add,
                    color: Colors.white,
                    size: 50,
                  ),

                  const SizedBox(height: 20),

                  TextFormField(

                    controller:
                        nameController,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration:
                        const InputDecoration(
                      labelText: 'Nome',
                      prefixIcon:
                          Icon(Icons.person),
                    ),

                    validator: (value) {

                      if (value == null ||
                          value.isEmpty) {

                        return 'Informe o nome';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 15),

                  TextFormField(

                    controller:
                        emailController,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration:
                        const InputDecoration(
                      labelText: 'Email',
                      prefixIcon:
                          Icon(Icons.email),
                    ),

                    validator: (value) {

                      if (value == null ||
                          value.isEmpty) {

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

                    controller:
                        passwordController,

                    obscureText: obscure,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration: InputDecoration(

                      labelText: 'Senha',

                      prefixIcon:
                          const Icon(Icons.lock),

                      suffixIcon: IconButton(

                        icon: Icon(

                          obscure
                              ? Icons.visibility_off
                              : Icons.visibility,
                        ),

                        onPressed: () {

                          setState(() {
                            obscure = !obscure;
                          });
                        },
                      ),
                    ),

                    validator: (value) {

                      if (value == null ||
                          value.isEmpty) {

                        return 'Informe a senha';
                      }

                      if (value.length < 4) {

                        return 'Senha muito curta';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(height: 25),

                  ElevatedButton(

                    onPressed:
                        isLoading
                            ? null
                            : register,

                    child: isLoading
                        ? const CircularProgressIndicator(
                            color: Colors.white,
                          )
                        : const Text(
                            'Cadastrar',
                          ),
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