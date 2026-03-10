// lib/models/game_model.dart
// File ini mendeskripsikan model data Game.
// Memisahkan struktur data menjadi model sendiri membuat kode lebih rapi dan 'modular'.

class Game {
  final String id;
  final String title;
  final String genre;
  final String description;
  final String imageUrl;
  final double rating;

  // Constructor model Game
  Game({
    required this.id,
    required this.title,
    required this.genre,
    required this.description,
    required this.imageUrl,
    required this.rating,
  });
}
