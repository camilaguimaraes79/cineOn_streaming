import 'package:flutter/material.dart';
import '../data/catalogo.dart';
import '../main.dart';
import '../widgets/capa_filme.dart';
import 'detalhes.dart';

class MinhaListaScreen extends StatelessWidget {
  const MinhaListaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Minha lista', style: TextStyle(fontWeight: FontWeight.bold))),
      body: ValueListenableBuilder<Set<int>>(
        valueListenable: ListaFavoritos.ids,
        builder: (context, favoritos, _) {
          final filmes = catalogo.where((filme) => favoritos.contains(filme.id)).toList();

          if (filmes.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.bookmark_border, color: azulEletrico, size: 58),
                    SizedBox(height: 14),
                    Text('Sua lista está vazia', style: TextStyle(color: branco, fontSize: 20, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text('Adicione filmes e séries pelos detalhes do conteúdo.', textAlign: TextAlign.center, style: TextStyle(color: Colors.white60)),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(18),
            itemCount: filmes.length,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (context, index) {
              final filme = filmes[index];
              return InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => DetalhesScreen(filme: filme))),
                child: Row(
                  children: [
                    CapaFilme(filme: filme, largura: 88, altura: 120),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(filme.titulo, style: const TextStyle(color: branco, fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(height: 6),
                          Text('${filme.ano} • ${filme.genero}', style: const TextStyle(color: Colors.white60)),
                          const SizedBox(height: 8),
                          Text(filme.classificacao, style: const TextStyle(color: azulEletrico)),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => ListaFavoritos.alternar(filme),
                      icon: const Icon(Icons.delete_outline, color: Colors.white70),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
