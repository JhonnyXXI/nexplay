import 'package:flutter/material.dart';

import '../data/catalogo.dart';
import '../widgets/card_filme.dart';
import '../widgets/titulo_secao.dart';

import 'detalhes.dart';

class PesquisaScreen extends StatelessWidget {
  const PesquisaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Resultados fixos para simular uma pesquisa
    final resultados = [
      catalogo[0],
      catalogo[1],
      catalogo[3],
      catalogo[4],
      catalogo[6],
      catalogo[7],
    ];

    return Padding(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // Campo de pesquisa
          TextField(
            decoration: InputDecoration(
              hintText: 'O que você quer assistir?',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: const Icon(Icons.mic),
              filled: true,
              fillColor: const Color(0xFF171A29),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 10),

          const TituloSecao(titulo: 'Resultados de pesquisa'),

          const Text(
            'Confira alguns conteúdos disponíveis',
            style: TextStyle(color: Colors.white54, fontSize: 14),
          ),

          const SizedBox(height: 20),

          // Resultados da pesquisa
          Expanded(
            child: GridView.builder(
              itemCount: resultados.length,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
                childAspectRatio: 0.60,
              ),

              itemBuilder: (context, index) {
                final filme = resultados[index];

                return CardFilme(
                  filme: filme,

                  onTap: () {
                    Navigator.push(
                      context,

                      MaterialPageRoute(
                        builder: (context) => DetalhesScreen(filme: filme),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
