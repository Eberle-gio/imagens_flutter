import 'dart:math';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ResultPage extends StatelessWidget {
  final String escolhaJogador;

  const ResultPage({
    super.key,
    required this.escolhaJogador,
  });

  @override
  Widget build(BuildContext context) {

    final opcoes = [
      "Pedra",
      "Papel",
      "Tesoura",
    ];

    final escolhaComputador =
        opcoes[Random().nextInt(opcoes.length)];

    String resultado;

    if (escolhaJogador == escolhaComputador) {
      resultado = "Empate!";
    } else if (
        (escolhaJogador == "Pedra" &&
            escolhaComputador == "Tesoura") ||
        (escolhaJogador == "Papel" &&
            escolhaComputador == "Pedra") ||
        (escolhaJogador == "Tesoura" &&
            escolhaComputador == "Papel")) {
      resultado = "Você venceu!";
    } else {
      resultado = "O computador venceu!";
    }

    String imagem(String escolha) {
      switch (escolha) {
        case "Pedra":
          return "images/pedra.png";
        case "Papel":
          return "images/papel.png";
        default:
          return "images/tesoura.png";
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Resultado", style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 97, 18, 110),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Você escolheu",
              style: TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 10),

            Image.asset(
              imagem(escolhaJogador),
              width: 120,
            ),

            Text(
              escolhaJogador,
              style: const TextStyle(
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Computador escolheu",
              style: TextStyle(fontSize: 22),
            ),

            const SizedBox(height: 10),

            Image.asset(
              imagem(escolhaComputador),
              width: 120,
            ),

            Text(
              escolhaComputador,
              style: const TextStyle(
                fontSize: 20,
              ),
            ),

            const SizedBox(height: 40),

            Text(
              resultado,
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: 220,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.go('/');
                },
                icon: const Icon(Icons.refresh),
                label: const Text(
                  "Jogar novamente",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}