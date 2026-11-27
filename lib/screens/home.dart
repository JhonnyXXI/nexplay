import 'package:flutter/material.dart';

import '../models/filme.dart';
import '../data/catalogo.dart';
import '../widgets/card_filme.dart';
import '../widgets/banner_destaque.dart';
import '../widgets/titulo_secao.dart';

import 'detalhes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // Abre a tela de detalhes
  void abrirDetalhes(BuildContext context, Filme filme) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => DetalhesScreen(filme: filme)),
    );
  }

  // Adiciona um filme à lista de favoritos
  void adicionarFavorito(BuildContext context, Filme filme) {
    if (!favoritos.contains(filme)) {
      favoritos.add(filme);
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${filme.titulo} está na sua lista!')),
    );
  }

  // Cria uma lista horizontal de filmes
  Widget criarSecao(BuildContext context, String titulo, List<Filme> filmes) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TituloSecao(titulo: titulo),

        SizedBox(
          height: 220,

          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: filmes.length,

            itemBuilder: (context, index) {
              final filme = filmes[index];

              return Container(
                width: 135,
                margin: const EdgeInsets.only(right: 12),

                child: CardFilme(
                  filme: filme,
                  onTap: () {
                    abrirDetalhes(context, filme);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final Filme destaque = catalogo.first;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner principal
          BannerDestaque(
            filme: destaque,

            onAssistir: () {
              abrirDetalhes(context, destaque);
            },

            onAdicionar: () {
              adicionarFavorito(context, destaque);
            },
          ),

          // Lançamentos
          criarSecao(context, 'Lançamentos', lancamentos),

          // Filmes populares
          criarSecao(context, 'Filmes populares', populares),

          // Conteúdos recomendados
          criarSecao(context, 'Recomendados para você', recomendados),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
