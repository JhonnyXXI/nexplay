import '../models/filme.dart';

const List<Filme> catalogo = [
  Filme(
    titulo: 'Interestelar',
    ano: 2014,
    genero: 'Ficção científica',
    classificacao: '12 anos',
    sinopse: 'Um grupo de astronautas viaja pelo espaço em busca de um novo planeta para garantir a sobrevivência da humanidade.',
    imagem: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
    banner: 'https://image.tmdb.org/t/p/w1280/xJHokMbljvjADYdit5fK5VQsXEG.jpg',
  ),

  Filme(
    titulo: 'John Wick 4',
    ano: 2023,
    genero: 'Ação',
    classificacao: '16 anos',
    sinopse:
        'John Wick enfrenta poderosos inimigos em sua busca pela liberdade.',
    imagem: 'https://image.tmdb.org/t/p/w500/vZloFAK7NmvMGKE7VkF5UHaz0I.jpg',
    banner: 'https://image.tmdb.org/t/p/w1280/h8gHn0OzBoaefsYseUByqsmEDMY.jpg',
  ),

  Filme(
    titulo: 'Avatar: O Caminho da Água',
    ano: 2022,
    genero: 'Aventura',
    classificacao: '12 anos',
    sinopse: 'Jake Sully e sua família enfrentam novos desafios para proteger Pandora.',
    imagem: 'https://image.tmdb.org/t/p/w500/t6HIqrRAclMCA60NsSmeqe9RmNV.jpg',
    banner: 'https://image.tmdb.org/t/p/w1280/s16H6tpK2utvwDtzZ8Qy4qm5Emw.jpg',
  ),

  Filme(
    titulo: 'Duna: Parte 2',
    ano: 2024,
    genero: 'Ficção científica',
    classificacao: '14 anos',
    sinopse: 'Paul Atreides se une aos Fremen enquanto busca justiça e enfrenta seu destino.',
    imagem: 'https://image.tmdb.org/t/p/w500/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
    banner: 'https://image.tmdb.org/t/p/w1280/xOMo8BRK7PfcJv2QWvP8jO0fL1K.jpg',
  ),

  Filme(
    titulo: 'Ilha do Medo',
    ano: 2010,
    genero: 'Suspense',
    classificacao: '16 anos',
    sinopse: 'Um investigador chega a uma ilha misteriosa para solucionar o desaparecimento de uma paciente.',
    imagem: 'https://image.tmdb.org/t/p/w500/kve20tXwUZpu4GUX8l6X7Z4jmL6.jpg',
    banner: 'https://image.tmdb.org/t/p/w1280/4aT2QTxTD8G5iB0vV2R5sM6cY1a.jpg',
  ),

  Filme(
    titulo: 'Deadpool & Wolverine',
    ano: 2024,
    genero: 'Ação',
    classificacao: '18 anos',
    sinopse: 'Deadpool e Wolverine embarcam em uma aventura que pode mudar o destino do multiverso.',
    imagem: 'https://image.tmdb.org/t/p/w500/8cdWjvZQUExUUTzyp4t6EDMubfO.jpg',
    banner: 'https://image.tmdb.org/t/p/w1280/yDHYTfA3R0jFYba16jBB1ef8oIt.jpg',
  ),

  Filme(
    titulo: 'Breaking Bad',
    ano: 2008,
    genero: 'Drama',
    classificacao: '18 anos',
    sinopse: 'Um professor de química enfrenta as consequências de suas escolhas após receber um diagnóstico grave.',
    imagem: 'https://image.tmdb.org/t/p/w500/ggFHVNu6YYI5L9pCfOacjizRGt.jpg',
    banner: 'https://image.tmdb.org/t/p/w1280/tsRy63Mu5cu8etL1X7ZLyf7UP1M.jpg',
  ),

  Filme(
    titulo: 'Stranger Things',
    ano: 2016,
    genero: 'Terror',
    classificacao: '16 anos',
    sinopse: 'Um grupo de amigos investiga acontecimentos sobrenaturais em uma pequena cidade.',
    imagem: 'https://image.tmdb.org/t/p/w500/uOOtwVbSr4QDjAGIifLDwpb2Pdl.jpg',
    banner: 'https://image.tmdb.org/t/p/w1280/56v2KjBlU4XaOv9rVYEQypROD7P.jpg',
  ),

  Filme(
    titulo: 'Gente Grande',
    ano: 2010,
    genero: 'Comédia',
    classificacao: '12 anos',
    sinopse: 'Cinco amigos de infância se reencontram para passar um divertido fim de semana com suas famílias.',
    imagem: 'https://image.tmdb.org/t/p/w500/cQGM5k1NtU85n4TUlrOrwijSCcm.jpg',
    banner: 'https://image.tmdb.org/t/p/w1280/cQGM5k1NtU85n4TUlrOrwijSCcm.jpg',
  ),
];

// Seção de lançamentos
final List<Filme> lancamentos = [catalogo[3], catalogo[5], catalogo[1]];

// Seção de filmes populares
final List<Filme> populares = [
  catalogo[0],
  catalogo[1],
  catalogo[2],
  catalogo[4],
];

// Seção de conteúdos recomendados
final List<Filme> recomendados = [catalogo[6], catalogo[7], catalogo[8]];

// Lista de favoritos
final List<Filme> favoritos = [catalogo[0], catalogo[4], catalogo[6]];

// Categorias disponíveis
const List<String> categorias = [
  'Todos',
  'Ação',
  'Comédia',
  'Terror',
  'Drama',
  'Suspense',
  'Aventura',
  'Ficção científica',
];
