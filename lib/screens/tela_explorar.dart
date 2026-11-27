import 'package:flutter/material.dart';
import '../data/catalogo.dart';
import '../main.dart';
import '../widgets/card_filme.dart';
import '../widgets/secao_titulo.dart';
import 'tela_pesquisa.dart';

class ExplorarScreen extends StatefulWidget {
  const ExplorarScreen({super.key});

  @override
  State<ExplorarScreen> createState() => _ExplorarScreenState();
}

class _ExplorarScreenState extends State<ExplorarScreen> {
  String categoriaSelecionada = 'Todos';
  final List<String> opcoes = ['Todos', ...categorias];

  @override
  Widget build(BuildContext context) {
    // 'Todos' mostra o catálogo separado por categoria; as demais, só a escolhida.
    final secoes = categoriaSelecionada == 'Todos'
        ? categorias
        : [categoriaSelecionada];
    return Scaffold(
      appBar: AppBar(
          title: const Text('Explorar',
              style: TextStyle(fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 16),
              child: Container(
                decoration: BoxDecoration(
                    color: azulProfundo,
                    borderRadius: BorderRadius.circular(14)),
                child: TextField(
                  readOnly: true,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const PesquisaScreen(abrirTeclado: true),
                    ),
                  ),
                  decoration: const InputDecoration(
                    hintText: 'Buscar filmes e séries',
                    hintStyle: TextStyle(color: Colors.white60),
                    prefixIcon: Icon(Icons.search, color: azulEletrico),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.all(15),
                  ),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 18),
              child: Text('Categorias',
                  style: TextStyle(
                      color: branco,
                      fontSize: 19,
                      fontWeight: FontWeight.bold)),
            ),
            const SizedBox(height: 10),
            SizedBox(
              height: 44,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                scrollDirection: Axis.horizontal,
                itemCount: opcoes.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (_, index) {
                  final categoria = opcoes[index];
                  final selecionada = categoria == categoriaSelecionada;
                  return ChoiceChip(
                    label: Text(categoria),
                    selected: selecionada,
                    selectedColor: azulEletrico,
                    backgroundColor: azulProfundo,
                    labelStyle:
                        TextStyle(color: selecionada ? azulMarinho : branco),
                    onSelected: (_) =>
                        setState(() => categoriaSelecionada = categoria),
                  );
                },
              ),
            ),
            for (final secao in secoes) ...[
              SecaoTitulo(titulo: secao),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: filmesDaCategoria(secao).length,
                  gridDelegate:
                      const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 150,
                    childAspectRatio: 0.52,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 10,
                  ),
                  itemBuilder: (_, index) => CardFilme(
                    filme: filmesDaCategoria(secao)[index],
                    expandido: true,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}