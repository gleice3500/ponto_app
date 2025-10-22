import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class MainPage extends StatelessWidget {
  final double empresaLat = -23.562573;  // substitua pela localização da empresa
  final double empresaLng = -46.654703; // substitua pela localização da empresa

  Future<double> _calcularDistancia() async {
    Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high); // obter a localização atual 
    return Geolocator.distanceBetween(position.latitude, position.longitude, empresaLat, empresaLng);
  }

  Future<void> _registrarPonto(BuildContext context) async { // função de registro de ponto
    double distancia = await _calcularDistancia(); // calcular a distancia atual

    if (distancia <= 100) {
      final user = FirebaseAuth.instance.currentUser;
      await FirebaseFirestore.instance.collection('pontos').add({ // adicionar ponto na firestore 
        'uid': user?.uid,
        'dataHora': DateTime.now(), // data e hora atual
        'localizacao': GeoPoint(empresaLat, empresaLng),// localização da empresa
      });

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Ponto registrado com sucesso!"))); // sucesso 
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Você está a mais de 100m da empresa!"))); // fora  do raio 
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Registrar Ponto")), // ponto de registro
      body: Center(
        child: ElevatedButton(
          child: Text("Registrar Ponto"),
          onPressed: () => _registrarPonto(context), // chamar a função de registro de ponto
        ),
      ),
    );
  }
}
