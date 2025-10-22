import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget { // botão customizado
  final String text;
  final VoidCallback onPressed;

  const CustomButton({super.key, required this.text, required this.onPressed}); // construtor

  @override
  Widget build(BuildContext context) { // construir o widget
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(text),
    );
  }
}
