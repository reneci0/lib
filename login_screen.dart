import 'package:flutter/material.dart';
import 'auth_service.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}


class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nicknameController = TextEditingController();
  final _auth = AuthService();
  bool esRegistro = true; // Para cambiar entre Login y Registro

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(esRegistro ? "Crear Cuenta" : "Iniciar Sesión")),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            if (esRegistro) 
              TextField(
                controller: _nicknameController,
                decoration: const InputDecoration(labelText: "Tu Apodo (Nickname)"),
              ),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: "Correo Electrónico"),
            ),
            TextField(
              controller: _passwordController,
              decoration: const InputDecoration(labelText: "Contraseña"),
              obscureText: true,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () async {
                String? error;
                if (esRegistro) {
                  error = await _auth.registrar(
                    _emailController.text, 
                    _passwordController.text, 
                    _nicknameController.text
                  );
                } else {
                  error = await _auth.login(_emailController.text, _passwordController.text);
                }

                if (error == null) {
                  // Si no hay error, vamos a la pantalla principal 
                  print("¡Éxito!");
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error)));
                }
              },
              child: Text(esRegistro ? "Registrarse" : "Entrar"),
            ),
            TextButton(
              onPressed: () => setState(() => esRegistro = !esRegistro),
              child: Text(esRegistro ? "¿Ya tienes cuenta? Loguéate" : "Crear una cuenta nueva"),
            )
          ],
        ),
      ),
    );
  }
}