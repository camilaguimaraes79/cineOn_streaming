# 🎬 CineOn

Aplicativo de streaming de filmes e séries feito em **Flutter**, desenvolvido como miniprojeto de interface no curso Técnico em Informática para Internet (Senac São Paulo).

O CineOn reúne um catálogo organizado por categorias, busca, tela de detalhes e uma lista pessoal para guardar o que a pessoa quer assistir. Todo o visual segue um tema escuro em tons de azul.

## Funcionalidades

- **Início:** destaque do dia e fileiras horizontais separadas por categoria (Séries, Animação, Comédia, Ficção científica, Ação e Aventura e Drama).
- **Explorar:** catálogo em grade, com filtro por categoria. Em "Todos", os títulos aparecem agrupados por categoria.
- **Pesquisa:** busca em tempo real por título, gênero, categoria, ano ou tipo (filme/série). Ignora acentos, então "acao" encontra "Ação".
- **Detalhes:** capa, ano, gênero, classificação indicativa e sinopse.
- **Minha lista:** adicione e remova títulos pela tela de detalhes.
- **Capas locais:** as imagens ficam dentro do projeto (`assets/imagens`). Quando um título ainda não tem capa, o app mostra um cartão com o nome dele.
- **Layout adaptável:** a grade ajusta o número de colunas conforme a largura da tela, do celular ao navegador.

##  Tecnologias

- [Flutter](https://flutter.dev/) 3
- [Dart](https://dart.dev/) 3
- Material Design 3

##  Estrutura do projeto

```
cineon/
├── assets/
│   └── imagens/          # capas dos filmes e séries
├── lib/
│   ├── main.dart         # tema, cores e navegação inferior
│   ├── data/
│   │   └── catalogo.dart # lista de títulos, categorias e Minha lista
│   ├── models/
│   │   └── filme.dart    # modelo de dados (Filme)
│   ├── screens/          # telas: início, explorar, pesquisa, detalhes e minha lista
│   └── widgets/          # componentes reutilizáveis: capa, card e título de seção
├── test/
│   └── widget_test.dart
└── pubspec.yaml
```

##  Como rodar

Pré-requisito: ter o [Flutter instalado](https://docs.flutter.dev/get-started/install).

```bash
# 1. Clone o repositório
git clone https://github.com/camilaguimaraes79/cineOn.git

# 2. Entre na pasta
cd cineOn

# 3. Instale as dependências
flutter pub get

# 4. Rode no navegador (ou escolha outro dispositivo)
flutter run -d chrome
```




Projeto feito apenas para fins de estudo. Os pôsteres e nomes de filmes e séries pertencem aos seus respectivos detentores e são usados aqui só como ilustração.

