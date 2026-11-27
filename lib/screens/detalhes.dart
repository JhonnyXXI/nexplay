import 'package:flutter/material.dart';

import '../models/filme.dart';
import '../data/catalogo.dart';

class DetalhesScreen extends StatefulWidget {
  final Filme filme;

  const DetalhesScreen({super.key, required this.filme});

  @override
  State<DetalhesScreen> createState() => _DetalhesScreenState();
}

class _DetalhesScreenState extends State<DetalhesScreen> {
  // Adiciona ou remove um filme dos favoritos
  void alterarFavorito() {
    final filme = widget.filme;

    bool adicionado = false;

    setState(() {
      if (favoritos.contains(filme)) {
        favoritos.remove(filme);
      } else {
        favoritos.add(filme);
        adicionado = true;
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          adicionado ? 'Adicionado à minha lista!' : 'Removido da minha lista!',
        ),
      ),
    );
  }

  // Simula a reprodução do conteúdo
  void assistirFilme() {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF171A29),

          title: const Text(
            'Reprodução',
            style: TextStyle(color: Colors.white),
          ),

          content: Text(
            'Reproduzindo ${widget.filme.titulo}...',
            style: const TextStyle(color: Colors.white70),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Fechar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final filme = widget.filme;

    final bool favorito = favoritos.contains(filme);

    return Scaffold(
      backgroundColor: const Color(0xFF0B0E17),

      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0E17),
        foregroundColor: Colors.white,

        title: const Text('Detalhes'),

        leading: IconButton(
          icon: const Icon(Icons.arrow_back),

          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Imagem de destaque
            Stack(
              children: [
                Image.network(
                  filme.banner,
                  height: 280,
                  width: double.infinity,
                  fit: BoxFit.cover,

                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      height: 280,
                      width: double.infinity,
                      color: const Color(0xFF171A29),

                      child: const Icon(
                        Icons.movie,
                        size: 80,
                        color: Colors.white54,
                      ),
                    );
                  },
                ),

                Container(
                  height: 280,

                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,

                      colors: [Colors.transparent, Color(0xFF0B0E17)],
                    ),
                  ),
                ),
              ],
            ),

            Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // Nome do filme
                  Text(
                    filme.titulo,

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Informações
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,

                    children: [
                      Text(
                        '${filme.ano}',
                        style: const TextStyle(color: Colors.white70),
                      ),

                      Text(
                        filme.genero,
                        style: const TextStyle(color: Colors.white70),
                      ),

                      Container(
                        padding: const EdgeInsets.all(6),

                        decoration: BoxDecoration(
                          color: const Color(0xFF292C3C),

                          borderRadius: BorderRadius.circular(6),
                        ),

                        child: Text(
                          filme.classificacao,

                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 24),

                  // Botão assistir
                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton.icon(
                      onPressed: assistirFilme,

                      icon: const Icon(Icons.play_arrow),

                      label: const Text('Assistir'),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF7C3AED),

                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Botão adicionar à lista
                  SizedBox(
                    width: double.infinity,
                    height: 50,

                    child: ElevatedButton.icon(
                      onPressed: alterarFavorito,

                      icon: Icon(favorito ? Icons.check : Icons.add),

                      label: Text(
                        favorito ? 'Na minha lista' : 'Adicionar à minha lista',
                      ),

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF292C3C),

                        foregroundColor: Colors.white,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  const Text(
                    'Sinopse',

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    filme.sinopse,

                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
