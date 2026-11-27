import 'package:flutter/material.dart';
import '../data/catalogo.dart';
import '../main.dart';
import '../widgets/card_filme.dart';
import '../widgets/capa_filme.dart';
import '../widgets/secao_titulo.dart';
import 'detalhes.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final destaque = catalogo.firstWhere((f) => f.titulo == 'Interestelar');

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'CineOn',
          style: TextStyle(
            color: azulEletrico,
            fontSize: 27,
            fontWeight: FontWeight.w900,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 18),
            child: Icon(
              Icons.account_circle_outlined,
              color: branco,
              size: 28,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Stack(
                children: [
                  Container(
                    height: 205,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(18),
                      gradient: const LinearGradient(
                        colors: [azulProfundo, Color(0xFF020817)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(18),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  'DESTAQUE CINEON',
                                  style: TextStyle(
                                    color: azulEletrico,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.2,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  destaque.titulo,
                                  style: const TextStyle(
                                    color: branco,
                                    fontSize: 23,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 7),
                                Text(
                                  '${destaque.ano} • ${destaque.genero}',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: azulEletrico,
                                    foregroundColor: azulMarinho,
                                  ),
                                  onPressed: () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => DetalhesScreen(
                                        filme: destaque,
                                      ),
                                    ),
                                  ),
                                  icon: const Icon(Icons.play_arrow),
                                  label: const Text('Ver detalhes'),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(right: 14),
                          child: CapaFilme(
                            filme: destaque,
                            largura: 105,
                            altura: 155,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            // Uma fileira para cada categoria, na ordem definida em catalogo.dart.
            for (final categoria in categorias)
              _FileiraCategoria(categoria: categoria),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

/// Título da categoria + lista horizontal com os filmes dela.
class _FileiraCategoria extends StatelessWidget {
  final String categoria;

  const _FileiraCategoria({required this.categoria});

  @override
  Widget build(BuildContext context) {
    final filmes = filmesDaCategoria(categoria);
    if (filmes.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SecaoTitulo(titulo: categoria),
        SizedBox(
          height: 246,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 18),
            scrollDirection: Axis.horizontal,
            itemCount: filmes.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (_, index) => CardFilme(filme: filmes[index]),
          ),
        ),
      ],
    );
  }
}
