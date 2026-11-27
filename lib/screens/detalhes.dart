import 'package:flutter/material.dart';
import '../data/catalogo.dart';
import '../main.dart';
import '../models/filme.dart';
import '../widgets/capa_filme.dart';

class DetalhesScreen extends StatelessWidget {
  final Filme filme;

  const DetalhesScreen({super.key, required this.filme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Detalhes'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 250,
                  width: double.infinity,
                  color: azulProfundo,
                  alignment: Alignment.center,
                  child: CapaFilme(filme: filme, largura: 165, altura: 225),
                ),
                Positioned(
                  right: 18,
                  top: 14,
                  child: ValueListenableBuilder<Set<int>>(
                    valueListenable: ListaFavoritos.ids,
                    builder: (_, favoritos, __) => IconButton.filled(
                      style: IconButton.styleFrom(backgroundColor: azulMarinho),
                      onPressed: () {
                        ListaFavoritos.alternar(filme);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(ListaFavoritos.contem(filme) ? 'Adicionado à minha lista' : 'Removido da minha lista')),
                        );
                      },
                      icon: Icon(favoritos.contains(filme.id) ? Icons.bookmark : Icons.bookmark_border, color: azulEletrico),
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
                  Text(filme.titulo, style: const TextStyle(color: branco, fontSize: 26, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _informacao(filme.ano),
                      _informacao(filme.genero),
                      _informacao(filme.classificacao),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text('Sinopse', style: TextStyle(color: azulEletrico, fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(filme.sinopse, style: const TextStyle(color: Colors.white70, fontSize: 15, height: 1.5)),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(backgroundColor: azulEletrico, foregroundColor: azulMarinho, padding: const EdgeInsets.all(14)),
                      onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reprodução demonstrativa do CineOn.'))),
                      icon: const Icon(Icons.play_arrow),
                      label: const Text('Assistir'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(foregroundColor: azulEletrico, side: const BorderSide(color: azulEletrico), padding: const EdgeInsets.all(14)),
                      onPressed: () {
                        ListaFavoritos.alternar(filme);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text(ListaFavoritos.contem(filme) ? 'Adicionado à minha lista' : 'Removido da minha lista')),
                        );
                      },
                      icon: const Icon(Icons.bookmark_add_outlined),
                      label: const Text('Adicionar à minha lista'),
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

  Widget _informacao(String texto) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
      decoration: BoxDecoration(color: azulProfundo, borderRadius: BorderRadius.circular(8)),
      child: Text(texto, style: const TextStyle(color: branco, fontSize: 12)),
    );
  }
}
