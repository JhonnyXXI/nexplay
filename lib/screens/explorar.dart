import 'package:flutter/material.dart';

import '../models/filme.dart';
import '../data/catalogo.dart';
import '../widgets/card_filme.dart';
import '../widgets/titulo_secao.dart';

import 'detalhes.dart';

class ExplorarScreen extends StatefulWidget {
  const ExplorarScreen({super.key});

  @override
  State<ExplorarScreen> createState() => _ExplorarScreenState();
}

class _ExplorarScreenState extends State<ExplorarScreen> {
  String categoriaSelecionada = 'Todos';

  @override
  Widget build(BuildContext context) {
    // Filtra os filmes pela categoria selecionada
    List<Filme> filmes = categoriaSelecionada == 'Todos'
        ? catalogo
        : catalogo.where((filme) {
            return filme.genero == categoriaSelecionada;
          }).toList();

    return Padding(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // Campo de pesquisa visual
          TextField(
            decoration: InputDecoration(
              hintText: 'Pesquisar filmes e séries',
              prefixIcon: const Icon(Icons.search),
              filled: true,
              fillColor: const Color(0xFF171A29),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const TituloSecao(titulo: 'Categorias'),

          // Categorias
          SizedBox(
            height: 45,

            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categorias.length,

              itemBuilder: (context, index) {
                final categoria = categorias[index];

                return Padding(
                  padding: const EdgeInsets.only(right: 8),

                  child: ChoiceChip(
                    label: Text(categoria),

                    selected: categoriaSelecionada == categoria,

                    selectedColor: const Color(0xFF7C3AED),

                    backgroundColor: const Color(0xFF171A29),

                    onSelected: (selecionado) {
                      setState(() {
                        categoriaSelecionada = categoria;
                      });
                    },
                  ),
                );
              },
            ),
          ),

          const TituloSecao(titulo: 'Catálogo'),

          // Catálogo de filmes
          Expanded(
            child: GridView.builder(
              itemCount: filmes.length,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 16,
                childAspectRatio: 0.60,
              ),

              itemBuilder: (context, index) {
                final filme = filmes[index];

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
