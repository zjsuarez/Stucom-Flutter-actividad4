import 'package:actividad4/core/routes.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final _userController = TextEditingController();
  final _passwordController = TextEditingController();

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Por favor, introduce una contraseña';
    }
    if (value.length < 7) {
      return 'Mínimo 7 caracteres';
    }

    final hasLetters = RegExp(r'[a-zA-Z]').hasMatch(value);
    final hasNumbers = RegExp(r'[0-9]').hasMatch(value);

    if (!hasLetters || !hasNumbers) {
      return 'Debe tener letras y números';
    }

    if (_passwordController.text != 'pass12345') {
      return 'Contraseña incorrecta';
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Login Page'),
        backgroundColor: Colors.blue,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 30),
                Image.network(
                  'https://yt3.googleusercontent.com/ytc/AIdro_nqx_sCd8ZIeIcodS0sfeMKJ8rVTslmQHUe_udwGNH2Pg=s900-c-k-c0x00ffffff-no-rj',
                  height: 100,
                ),
                const SizedBox(height: 40),

                TextFormField(
                  controller: _userController,
                  decoration: const InputDecoration(
                    labelText: 'usuario',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value != 'user') {
                      return 'Usuario incorrecto';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: '*******',
                    border: OutlineInputBorder(),
                  ),
                  validator: _validatePassword,
                ),

                const SizedBox(height: 10),
                TextButton(
                  onPressed: () {},
                  child: const Text('Forgot Password'),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _onLoginPressed,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Login', style: TextStyle(fontSize: 20)),
                  ),
                ),

                const SizedBox(height: 30),
                const Text('New User? Create Account'),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onLoginPressed() {
    if (_formKey.currentState!.validate()) {
      if (_userController.text == 'user' &&
          _passwordController.text == 'pass12345') {
        Navigator.pushReplacementNamed(context, Routes.home);
      }
    }
  }
}
