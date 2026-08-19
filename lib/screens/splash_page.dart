import 'package:flutter/material.dart';

import 'home_page.dart';

class SplashPage extends StatelessWidget {
  final bool temaEscuro;
  final Function(bool) onTemaAlterado;

  const SplashPage({
    super.key,
    required this.temaEscuro,
    required this.onTemaAlterado,
  });

  @override
  Widget build(BuildContext context) {
    final corPrincipal = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: Center(
        child: Container(
          width: 320,
          padding: const EdgeInsets.all(30),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Ícone
              Container(
                width: 110,
                height: 110,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE0B2),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: corPrincipal, width: 2),
                ),
                child: Icon(
                  Icons.directions_walk,
                  size: 60,
                  color: corPrincipal,
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'Caminhadas',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 30),

              // Tema escuro
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Tema escuro', style: TextStyle(fontSize: 16)),

                  const SizedBox(width: 10),

                  Switch(
                    value: temaEscuro,
                    activeColor: corPrincipal,
                    onChanged: onTemaAlterado,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Botão entrar
              SizedBox(
                width: 150,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const HomePage()),
                    );
                  },
                  child: const Text('Entrar', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
