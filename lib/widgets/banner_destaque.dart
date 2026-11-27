import 'package:flutter/material.dart';

import '../models/filme.dart';

class BannerDestaque extends StatelessWidget {
  final Filme filme;
  final VoidCallback onAssistir;
  final VoidCallback onAdicionar;

  const BannerDestaque({
    super.key,
    required this.filme,
    required this.onAssistir,
    required this.onAdicionar,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 320,
      width: double.infinity,

      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),

      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),

        child: Stack(
          fit: StackFit.expand,
          children: [
            // Imagem de fundo
            Image.network(
              filme.banner,
              fit: BoxFit.cover,

              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: const Color(0xFF171A29),
                  child: const Center(
                    child: Icon(Icons.movie, size: 80, color: Colors.white54),
                  ),
                );
              },
            ),

            // Gradiente escuro sobre a imagem
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.black87, Colors.black],
                ),
              ),
            ),

            // Informações do filme
            Positioned(
              left: 16,
              right: 16,
              bottom: 16,

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'EM DESTAQUE',
                    style: TextStyle(
                      color: Color(0xFFA78BFA),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    filme.titulo,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    '${filme.ano} • ${filme.genero} • '
                    '${filme.classificacao}',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),

                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: onAssistir,

                          icon: const Icon(Icons.play_arrow),

                          label: const Text('Assistir'),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF7C3AED),
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: onAdicionar,

                          icon: const Icon(Icons.add),

                          label: const Text('Minha lista'),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF292C3C),
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                      ),
                    ],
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
