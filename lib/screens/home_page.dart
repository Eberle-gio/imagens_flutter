import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Jokenpô", style: TextStyle(color: Colors.white),),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 97, 18, 110),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            const Text(
              "Faça sua escolha",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(
              width: 230,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.push(
                    '/resultado',
                    extra: 'Pedra',
                  );
                },
                icon: Image.asset(
                  'images/pedra.png',
                  width: 35,
                ),
                label: const Text(
                  'Pedra',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: 230,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.push(
                    '/resultado',
                    extra: 'Papel',
                  );
                },
                icon: Image.asset(
                  'images/papel.png',
                  width: 35,
                ),
                label: const Text(
                  'Papel',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              width: 230,
              height: 60,
              child: ElevatedButton.icon(
                onPressed: () {
                  context.push(
                    '/resultado',
                    extra: 'Tesoura',
                  );
                },
                icon: Image.asset(
                  'images/tesoura.png',
                  width: 35,
                ),
                label: const Text(
                  'Tesoura',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}