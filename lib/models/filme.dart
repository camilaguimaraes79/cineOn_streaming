class Filme {
  final int id;
  final String titulo;
  final String ano;
  final String genero;

  /// Categoria usada para separar o catálogo (ver `categorias` em catalogo.dart).
  final String categoria;
  final String classificacao;
  final String sinopse;

  /// Caminho da capa em assets/imagens/. Vazio = ainda sem capa.
  final String imagem;
  final String tipo;

  const Filme({
    required this.id,
    required this.titulo,
    required this.ano,
    required this.genero,
    required this.categoria,
    required this.classificacao,
    required this.sinopse,
    this.imagem = '',
    this.tipo = 'Filme',
  });
}
