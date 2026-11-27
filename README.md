# CineOn

Projeto Flutter desenvolvido para atender ao **Miniprojeto de Interface**.

## Identidade visual
- Azul-marinho: `#071526`
- Azul profundo: `#123B67`
- Azul-elétrico: `#38BDF8`
- Branco: `#FFFFFF`

## Telas
1. Home: banner de destaque, lançamentos, filmes populares, recomendações e navegação inferior.
2. Explorar: categorias e catálogo em grade.
3. Detalhes: capa, título, ano, gênero, classificação, sinopse, botão Assistir e opção de adicionar à lista.
4. Pesquisa: campo visual e resultados fixos (não funcional, conforme permitido pelo enunciado).
5. Minha lista: conteúdos favoritados durante a execução do aplicativo.

## Como executar no Chrome

Abra o terminal na pasta `cineon_flutter` e execute os comandos:

```bash
flutter create .
flutter pub get
flutter run -d chrome
```

O comando `flutter create .` gera os arquivos de plataforma do projeto (incluindo a pasta `web`) sem apagar os arquivos da pasta `lib`.

## Observações
- O botão **Assistir** apresenta uma resposta visual demonstrativa; o enunciado não exige streaming real.
- A pesquisa é estática, conforme permitido pelo professor.
- A lista de favoritos é mantida em memória durante a execução, sem banco de dados.
- As capas são carregadas pela internet. Se alguma imagem não carregar, o aplicativo apresenta um cartão alternativo com o título.
