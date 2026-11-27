import 'package:flutter/material.dart';

import '../data/catalogo.dart';
import '../widgets/titulo_secao.dart';

import 'detalhes.dart';

class MinhaListaScreen extends StatefulWidget {
  const MinhaListaScreen({super.key});

  @override
  State<MinhaListaScreen> createState() => _MinhaListaScreenState();
}

class _MinhaListaScreenState extends State<MinhaListaScreen> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const TituloSecao(titulo: 'Meus favoritos'),

          Text(
            '${favoritos.length} conteúdos salvos',

            style: const TextStyle(color: Colors.white54, fontSize: 14),
          ),

          const SizedBox(height: 20),

          Expanded(
            child: favoritos.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        Icon(
                          Icons.bookmark_border,
                          size: 70,
                          color: Colors.white38,
                        ),

                        SizedBox(height: 15),

                        Text(
                          'Sua lista está vazia',
                          style: TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    itemCount: favoritos.length,

                    itemBuilder: (context, index) {
                      final filme = favoritos[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),

                        decoration: BoxDecoration(
                          color: const Color(0xFF171A29),

                          borderRadius: BorderRadius.circular(12),
                        ),

                        child: ListTile(
                          contentPadding: const EdgeInsets.all(10),

                          // Capa do filme
                          leading: ClipRRect(
                            borderRadius: BorderRadius.circular(8),

                            child: Image.network(
                              filme.imagem,
                              width: 55,
                              height: 80,
                              fit: BoxFit.cover,

                              errorBuilder: (context, error, stackTrace) {
                                return const SizedBox(
                                  width: 55,

                                  child: Icon(Icons.movie),
                                );
                              },
                            ),
                          ),

                          // Nome do filme
                          title: Text(
                            filme.titulo,

                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          // Informações
                          subtitle: Text(
                            '${filme.ano} • ${filme.genero}',

                            style: const TextStyle(color: Colors.white54),
                          ),

                          // Botão remover
                          trailing: IconButton(
                            icon: const Icon(
                              Icons.delete_outline,
                              color: Colors.redAccent,
                            ),

                            onPressed: () {
                              setState(() {
                                favoritos.remove(filme);
                              });

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${filme.titulo} removido!'),
                                ),
                              );
                            },
                          ),

                          // Abre os detalhes
                          onTap: () async {
                            await Navigator.push(
                              context,

                              MaterialPageRoute(
                                builder: (context) =>
                                    DetalhesScreen(filme: filme),
                              ),
                            );

                            if (!mounted) return;

                            setState(() {});
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
