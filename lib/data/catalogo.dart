import 'package:flutter/foundation.dart';
import '../models/filme.dart';

/// Ordem em que as categorias aparecem na tela inicial e no Explorar.
const List<String> categorias = [
  'Séries',
  'Animação',
  'Comédia',
  'Ficção científica',
  'Ação e Aventura',
  'Drama',
];

/// Capas ficam em assets/imagens/. Deixe [imagem] vazio quando ainda não
/// tiver a capa: o app mostra um cartão com o título no lugar.
const List<Filme> catalogo = [
  Filme(
    id: 1,
    titulo: 'Divertida-Mente 2',
    ano: '2024',
    genero: 'Animação',
    categoria: 'Animação',
    classificacao: 'Livre',
    sinopse:
        'Com a chegada da adolescência, novas emoções aparecem na mente de Riley e mudam a rotina do grupo que já conhecemos.',
    imagem: 'assets/imagens/divertidamente_2.jpg',
  ),
  Filme(
    id: 7,
    titulo: 'Barbie',
    ano: '2023',
    genero: 'Comédia',
    categoria: 'Comédia',
    classificacao: '12 anos',
    sinopse:
        'Depois de viver dias perfeitos na Barbielândia, Barbie parte para o mundo real e descobre novas possibilidades sobre si mesma.',
    imagem: 'assets/imagens/barbie.jpg',
  ),
  Filme(
    id: 8,
    titulo: 'Esposa de Mentirinha',
    ano: '2011',
    genero: 'Comédia / Romance',
    categoria: 'Comédia',
    classificacao: '12 anos',
    sinopse:
        'Um cirurgião plástico finge estar em um casamento falido e convence sua assistente a se passar por sua futura ex-esposa.',
    imagem: 'assets/imagens/esposa_de_mentirinha.jpg',
  ),
  Filme(
    id: 9,
    titulo: 'S.O.S. Mulheres ao Mar',
    ano: '2014',
    genero: 'Comédia',
    categoria: 'Comédia',
    classificacao: '12 anos',
    sinopse:
        'Uma mulher embarca em um cruzeiro para tentar reconquistar seu ex-marido.',
    imagem: 'assets/imagens/s.o.s_mulheres_ao_mar.jpg',
  ),
  Filme(
    id: 10,
    titulo: 'S.O.S. Mulheres ao Mar 2',
    ano: '2015',
    genero: 'Comédia',
    categoria: 'Comédia',
    classificacao: '12 anos',
    sinopse: 'Uma nova aventura cheia de confusões e situações inesperadas.',
    imagem: 'assets/imagens/s_o_s_mulheres_ao_mar_2.jpg',
  ),
  Filme(
    id: 12,
    titulo: 'Casamento Grego 2',
    ano: '2016',
    genero: 'Comédia romântica',
    categoria: 'Comédia',
    classificacao: 'Livre',
    sinopse:
        'A família Portokalos se reúne para mais uma grande confusão familiar.',
    imagem: 'assets/imagens/casamento_grego_2.jpg',
  ),
  Filme(
    id: 13,
    titulo: 'Casamento Grego 3',
    ano: '2023',
    genero: 'Comédia romântica',
    categoria: 'Comédia',
    classificacao: 'Livre',
    sinopse:
        'A família Portokalos faz uma viagem à Grécia e se reencontra para mais um capítulo cheio de emoção e confusão.',
    imagem: 'assets/imagens/casamento_grego_3.jpg',
  ),
  Filme(
    id: 18,
    titulo: 'Interestelar',
    ano: '2014',
    genero: 'Ficção científica',
    categoria: 'Ficção científica',
    classificacao: '10 anos',
    sinopse:
        'Uma equipe de exploradores viaja além desta galáxia para descobrir se a humanidade pode ter um futuro entre as estrelas.',
    imagem: 'assets/imagens/interestelar.jpg',
  ),
  Filme(
    id: 23,
    titulo: 'Pantera Negra: Wakanda Para Sempre',
    ano: '2022',
    genero: 'Ação',
    categoria: 'Ação e Aventura',
    classificacao: '14 anos',
    sinopse:
        'O povo de Wakanda enfrenta novos desafios enquanto luta para proteger seu reino e honrar o legado de T’Challa.',
    imagem: 'assets/imagens/pantera_negra.jpg',
  ),
  Filme(
    id: 27,
    titulo: 'Um Sonho Possível',
    ano: '2009',
    genero: 'Drama',
    categoria: 'Drama',
    classificacao: '10 anos',
    sinopse:
        'Um jovem encontra apoio e oportunidades para transformar sua vida.',
    imagem: 'assets/imagens/um_sonho_possivel.jpg',
  ),
  Filme(
    id: 28,
    titulo: 'Stranger Things',
    ano: '2016',
    genero: 'Ficção científica / Drama',
    categoria: 'Séries',
    classificacao: '16 anos',
    sinopse:
        'Em uma pequena cidade, o desaparecimento de um garoto leva seus amigos a descobrirem acontecimentos sobrenaturais e segredos do governo.',
    imagem: 'assets/imagens/stranger_things.jpg',
    tipo: 'Série',
  ),
  Filme(
    id: 29,
    titulo: 'Wandinha',
    ano: '2022',
    genero: 'Comédia / Mistério',
    categoria: 'Séries',
    classificacao: '12 anos',
    sinopse:
        'Wandinha Addams investiga mistérios na Escola Nunca Mais enquanto aprende a lidar com seus poderes e novas amizades.',
    imagem: 'assets/imagens/wandinha.jpg',
    tipo: 'Série',
  ),
  Filme(
    id: 30,
    titulo: 'Lucifer',
    ano: '2016',
    genero: 'Fantasia / Mistério',
    categoria: 'Séries',
    classificacao: '16 anos',
    sinopse:
        'Lucifer abandona o inferno e passa a viver em Los Angeles, onde ajuda a polícia a resolver crimes.',
    imagem: 'assets/imagens/lucifer_serie.jpg',
    tipo: 'Série',
  ),
  Filme(
    id: 31,
    titulo: 'O Mentalista',
    ano: '2008',
    genero: 'Crime / Mistério',
    categoria: 'Séries',
    classificacao: '14 anos',
    sinopse:
        'Patrick Jane utiliza sua habilidade de observação para ajudar a polícia a solucionar crimes.',
    imagem: 'assets/imagens/mentalista.jpg',
    tipo: 'Série',
  )
];

/// Filmes e séries de uma categoria, na ordem do catálogo.
List<Filme> filmesDaCategoria(String categoria) =>
    catalogo.where((filme) => filme.categoria == categoria).toList();

class ListaFavoritos {
  static final ValueNotifier<Set<int>> ids = ValueNotifier<Set<int>>({});

  static void alternar(Filme filme) {
    final atualizados = Set<int>.from(ids.value);
    if (atualizados.contains(filme.id)) {
      atualizados.remove(filme.id);
    } else {
      atualizados.add(filme.id);
    }
    ids.value = atualizados;
  }

  static bool contem(Filme filme) => ids.value.contains(filme.id);
}
