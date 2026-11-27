import 'package:flutter/material.dart';
import '../data/catalogo.dart';
import '../main.dart';
import '../models/filme.dart';
import '../widgets/card_filme.dart';

class PesquisaScreen extends StatefulWidget {
  /// true quando a tela é aberta pelo campo de busca do Explorar:
  /// o teclado já abre e aparece o botão de voltar.
  final bool abrirTeclado;

  const PesquisaScreen({super.key, this.abrirTeclado = false});

  @override
  State<PesquisaScreen> createState() => _PesquisaScreenState();
}

class _PesquisaScreenState extends State<PesquisaScreen> {
  final TextEditingController controlador = TextEditingController();
  String texto = '';

  @override
  void dispose() {
    controlador.dispose();
    super.dispose();
  }

  /// Tira acentos e deixa minúsculo: "acao" encontra "Ação".
  String _normalizar(String valor) {
    const de = 'áàâãäéèêëíìîïóòôõöúùûüç';
    const para = 'aaaaaeeeeiiiiooooouuuuc';
    var resultado = valor.toLowerCase();
    for (var i = 0; i < de.length; i++) {
      resultado = resultado.replaceAll(de[i], para[i]);
    }
    return resultado.trim();
  }

  List<Filme> _buscar() {
    final termo = _normalizar(texto);
    return catalogo.where((filme) {
      final alvo = _normalizar(
          '${filme.titulo} ${filme.genero} ${filme.categoria} ${filme.ano} ${filme.tipo}');
      return alvo.contains(termo);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final buscando = texto.trim().isNotEmpty;
    final resultados = buscando
        ? _buscar()
        : catalogo.where((f) => f.imagem.isNotEmpty).take(6).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesquisa',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration: BoxDecoration(
                  color: azulProfundo,
                  borderRadius: BorderRadius.circular(14)),
              child: TextField(
                controller: controlador,
                autofocus: widget.abrirTeclado,
                textInputAction: TextInputAction.search,
                style: const TextStyle(color: branco),
                cursorColor: azulEletrico,
                onChanged: (valor) => setState(() => texto = valor),
                decoration: InputDecoration(
                  hintText: 'O que você quer assistir?',
                  hintStyle: const TextStyle(color: Colors.white60),
                  prefixIcon: const Icon(Icons.search, color: azulEletrico),
                  suffixIcon: buscando
                      ? IconButton(
                          icon: const Icon(Icons.close, color: Colors.white70),
                          onPressed: () {
                            controlador.clear();
                            setState(() => texto = '');
                          },
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.all(15),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              buscando
                  ? '${resultados.length} resultado(s) para "${texto.trim()}"'
                  : 'Resultados populares',
              style: const TextStyle(
                  color: branco, fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            if (resultados.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(vertical: 40),
                child: Center(
                  child: Column(
                    children: [
                      Icon(Icons.search_off, color: azulEletrico, size: 52),
                      SizedBox(height: 10),
                      Text('Nada encontrado',
                          style: TextStyle(
                              color: branco,
                              fontSize: 18,
                              fontWeight: FontWeight.bold)),
                      SizedBox(height: 6),
                      Text('Tente o nome do filme, a categoria ou o gênero.',
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white60)),
                    ],
                  ),
                ),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemCount: resultados.length,
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 150,
                  childAspectRatio: 0.52,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 10,
                ),
                itemBuilder: (_, index) =>
                    CardFilme(filme: resultados[index], expandido: true),
              ),
          ],
        ),
      ),
    );
  }
}