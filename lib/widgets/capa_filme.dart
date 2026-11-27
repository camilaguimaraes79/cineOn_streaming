import 'package:flutter/material.dart';
import '../models/filme.dart';
import '../main.dart';

class CapaFilme extends StatelessWidget {
  final Filme filme;
  final double largura;
  final double altura;

  /// Quando true, a capa ocupa todo o espaço disponível (usado nas grades).
  final bool expandir;

  const CapaFilme({
    super.key,
    required this.filme,
    this.largura = 125,
    this.altura = 180,
    this.expandir = false,
  });

  @override
  Widget build(BuildContext context) {
    final conteudo = filme.imagem.isEmpty
        ? _semCapa()
        : Image.asset(
            filme.imagem,
            fit: BoxFit.cover,
            alignment: Alignment.center,
            errorBuilder: (context, error, stackTrace) => _semCapa(),
          );

    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: expandir
          ? SizedBox.expand(child: conteudo)
          : SizedBox(width: largura, height: altura, child: conteudo),
    );
  }

  Widget _semCapa() {
    return Container(
      color: azulProfundo,
      alignment: Alignment.center,
      padding: const EdgeInsets.all(10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.movie_outlined, color: azulEletrico, size: 38),
          const SizedBox(height: 8),
          Text(
            filme.titulo,
            textAlign: TextAlign.center,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: branco, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
