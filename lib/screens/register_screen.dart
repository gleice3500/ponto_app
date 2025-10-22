import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  Future register() async {
    await FirebaseAuth.instance.createUserWithEmailAndPassword( // criar usuario com email e senha 
      email: emailController.text.trim(),
      password: passwordController.text.trim(), // remover espaços desnecesarios 
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registrar")), // barra de titulo 
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: emailController, decoration: InputDecoration(labelText: 'Email ou NIF')),// campo de email ou NIF
            TextField(controller: passwordController, obscureText: true, decoration: InputDecoration(labelText: 'Senha')), // campo de senha
            ElevatedButton(
              child: Text("Registrar"), // botao de registro 
              onPressed: () async {
                await register(); // chamar a função de registro 
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}
// tela de registro de usuario co email e senha usandi firabase ou nif autenticacao.