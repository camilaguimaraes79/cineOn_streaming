import 'package:flutter/material.dart';
import '../models/filme.dart';
import '../screens/detalhes.dart';
import 'capa_filme.dart';

class CardFilme extends StatelessWidget {
  final Filme filme;

  /// true = o card preenche a célula da grade, sem sobrar espaço nas laterais.
  final bool expandido;

  const CardFilme({super.key, required this.filme, this.expandido = false});

  @override
  Widget build(BuildContext context) {
    final textos = [
      const SizedBox(height: 6),
      Text(
        filme.titulo,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
            color: Colors.white, fontWeight: FontWeight.w600),
      ),
      Text(
        '${filme.ano} • ${filme.genero}',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(color: Colors.white60, fontSize: 11),
      ),
    ];

    final card = InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DetalhesScreen(filme: filme)),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (expandido)
            Expanded(child: CapaFilme(filme: filme, expandir: true))
          else
            CapaFilme(filme: filme),
          ...textos,
        ],
      ),
    );

    return expandido ? card : SizedBox(width: 130, child: card);
  }
}
