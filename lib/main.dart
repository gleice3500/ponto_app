// Importa o pacote principal do Flutter para construir interfaces gráficas.
import 'package:flutter/material.dart';

// Importa o pacote do Firebase, usado para inicializar e conectar o app ao backend do Firebase.
import 'package:firebase_core/firebase_core.dart';

// Importa o arquivo onde está a tela inicial (HomePage).

// A função main() é o ponto de entrada do app Flutter.
// O "async" permite usar "await" dentro dela (para esperar inicializações).
void main() async {
  // Garante que o Flutter está completamente inicializado antes de rodar qualquer código assíncrono.
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializa o Firebase — isso conecta o app ao projeto configurado no Firebase.
  await Firebase.initializeApp();

  // Executa o app chamando o widget raiz (MyApp).
  runApp(MyApp());
}

// Classe principal do aplicativo, que estende StatelessWidget (não tem estado interno).
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // MaterialApp é o widget que configura o estilo e a navegação do app.
    return MaterialApp(
      // Título do aplicativo (aparece em alguns lugares, como alternador de apps).
      title: 'Registro de Ponto',

      // Remove a faixa "debug" do canto superior direito.
      debugShowCheckedModeBanner: false,

      // Define a tela inicial que será mostrada ao abrir o app.
      home: HomePage(),
    );
  }
}

// Tela inicial simples (StatelessWidget = sem estado).
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Scaffold fornece a estrutura básica de uma tela (AppBar, Body, FloatingButton etc).
    return Scaffold(
      // Barra superior da tela (AppBar)
      appBar: AppBar(
        // Título exibido na barra superior.
        title: Text('Página Inicial'),
      ),

      // Corpo (conteúdo principal) da tela.
      body: Center(
        // Centraliza o texto na tela.
        child: Text('Bem-vindo à página inicial!'),
      ),
    );
  }
}
