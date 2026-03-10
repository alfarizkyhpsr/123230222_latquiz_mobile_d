// lib/data/game_data.dart
// Data statis/dummy untuk list game yang akan ditampilkan.
import '../models/game_model.dart';

final List<Game> dummyGameList = [
  Game(
    id: '1',
    title: 'Genshin Impact',
    genre: 'Action RPG',
    description: 'Game petualangan open-world dengan sistem elemen yang saling bereaksi. Anda akan menjelajahi Teyvat sebagai Traveler dari dunia lain untuk mencari saudara yang hilang.',
    imageUrl: 'lib/assets/genshin-logo.png', // Menggunakan path asset lokal
    rating: 4.8,
  ),
  Game(
    id: '2',
    title: 'Mobile Legends: Bang Bang',
    genre: 'MOBA',
    description: 'Game MOBA 5v5 di perangkat mobile yang sangat populer di Asia Tenggara. Pilih hero favoritmu dan bangun tim tangguh untuk menghancurkan markas lawan.',
    imageUrl: 'lib/assets/mobilelegends-logo.png', // Menggunakan path asset lokal
    rating: 4.5,
  ),
  Game(
    id: '3',
    title: 'PUBG Mobile',
    genre: 'Battle Royale',
    description: 'Terjun ke medan pertempuran epik dengan 100 pemain dan berusahalah menjadi pemain atau tim terakhir yang bertahan hidup. Menyediakan berbagai map yang menantang.',
    imageUrl: 'lib/assets/pubgm-logo.png', // Menggunakan path asset lokal
    rating: 4.6,
  ),
  Game(
    id: '4',
    title: 'Valorant',
    genre: 'Tactical Shooter',
    description: 'Game tembak-menembak taktis hero berbasis karakter 5v5 yang dikembangkan oleh Riot Games. Menggabungkan kemampuan agen unik dengan permainan senjata yang presisi.',
    imageUrl: 'lib/assets/valorant-logo.png', // Menggunakan path asset lokal
    rating: 4.7,
  ),
  Game(
    id: '5',
    title: 'Minecraft',
    genre: 'Sandbox / Survival',
    description: 'Game sandbox legendaris di mana pemain dapat mengeksplorasi dunia tanpa batas, membangun struktur yang menakjubkan dengan blok-blok 3D, dan bertahan dari ancaman mob malam.',
    imageUrl: 'lib/assets/minecraft-logo.png', // Menggunakan path asset lokal
    rating: 4.9,
  ),
];
