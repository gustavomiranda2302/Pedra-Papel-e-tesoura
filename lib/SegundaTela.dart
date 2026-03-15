import 'package:flutter/material.dart';
import 'dart:math';

class Segundatela extends StatelessWidget {
  final int escolha;

  const Segundatela({super.key, required this.escolha});

  @override
  Widget build(BuildContext context) {
    Random random = Random();
    int escolhaPC = random.nextInt(3);

    List<String> imagens = [
      'assets/images/pedra.png',
      'assets/images/papel.png',
      'assets/images/tesoura.png',
    ];

    String resultado;
    String imagemResultado;

    if (escolhaPC == escolha) {
      resultado = "Empate!";
      imagemResultado = 'assets/images/icons8-aperto-de-mãos-100.png';
    } else if ((escolha == 0 && escolhaPC == 2) ||
        (escolha == 1 && escolhaPC == 0) ||
        (escolha == 2 && escolhaPC == 1)) {
      resultado = "Ganhou!";
      imagemResultado = 'assets/images/icons8-vitória-48.png';
    } else {
      resultado = "Perdeu!";
      imagemResultado = 'assets/images/icons8-perder-48.png';
    }

    return Scaffold(
      appBar: AppBar(title: Text("Resultado")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Você escolheu:"),
            Image.asset(imagens[escolha], width: 100),
            SizedBox(height: 20),
            Text("Computador escolheu:"),
            Image.asset(imagens[escolhaPC], width: 100),
            SizedBox(height: 30),
            Text(
              resultado,
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Image.asset(imagemResultado, width: 80),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Jogar de novo"),
            ),
          ],
        ),
      ),
    );
  }
}