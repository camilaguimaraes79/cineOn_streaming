import 'package:flutter/material.dart';
import '../main.dart';

class SecaoTitulo extends StatelessWidget {
  final String titulo;
  final String? acao;
  final VoidCallback? aoTocar;

  const SecaoTitulo({
    super.key,
    required this.titulo,
    this.acao,
    this.aoTocar,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            titulo,
            style: const TextStyle(
              color: branco,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          if (acao != null)
            TextButton(
              onPressed: aoTocar,
              child: Text(acao!, style: const TextStyle(color: azulEletrico)),
            ),
        ],
      ),
    );
  }
}
