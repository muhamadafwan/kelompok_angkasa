import 'package:flutter/material.dart';

class Planet {
  final String name;
  final String desc;
  final String details;
  final Color color;
  final bool isSun;
  final String imagePath;

  const Planet({
    required this.name,
    required this.desc,
    required this.details,
    required this.color,
    required this.imagePath,
    this.isSun = false,
  });
}

final List<Planet> planetList = [
  const Planet(
    name: "Matahari",
    desc: "Bintang Pusat",
    imagePath: "assets/planets/matahari.png",
    details: "Matahari adalah bintang di pusat Tata Surya. Bola plasma panas ini menjadi sumber energi utama bagi kehidupan di Bumi.",
    color: Colors.orange,
    isSun: true,
  ),
  const Planet(
    name: "Merkurius",
    desc: "Kawah Abu",
    imagePath: "assets/planets/merkurius.png",
    details: "Merkurius adalah planet terkecil dan terdekat dengan Matahari. Suhu permukaannya sangat ekstrem antara siang dan malam.",
    color: Colors.grey,
  ),
  const Planet(
    name: "Venus",
    desc: "Panas Berawan",
    imagePath: "assets/planets/venus.png",
    details: "Venus memiliki atmosfer tebal beracun yang memerangkap panas, menjadikannya planet terpanas di Tata Surya.",
    color: Colors.orangeAccent,
  ),
  const Planet(
    name: "Bumi",
    desc: "Kehidupan",
    imagePath: "assets/planets/bumi.png",
    details: "Bumi adalah satu-satunya planet yang diketahui menunjang kehidupan, dengan 70% permukaannya tertutup air.",
    color: Colors.blue,
  ),
  const Planet(
    name: "Mars",
    desc: "Tanah Merah",
    imagePath: "assets/planets/mars.png",
    details: "Mars memiliki gunung berapi terbesar di Tata Surya, Olympus Mons. Warnanya merah karena oksida besi.",
    color: Colors.redAccent,
  ),
  const Planet(
    name: "Jupiter",
    desc: "Raksasa Gas",
    imagePath: "assets/planets/jupiter.png",
    details: "Jupiter adalah planet terbesar. Bintik Merah Raksasa-nya adalah badai yang telah berlangsung ratusan tahun.",
    color: Colors.brown,
  ),
  const Planet(
    name: "Saturnus",
    desc: "Cincin Es",
    imagePath: "assets/planets/saturnus.png",
    details: "Saturnus dikenal dengan cincin spektakulernya yang tersusun dari es dan batu.",
    color: Colors.amber,
  ),
  const Planet(
    name: "Uranus",
    desc: "Dingin",
    imagePath: "assets/planets/uranus.png",
    details: "Uranus adalah planet terdingin dan berotasi miring hampir 90 derajat.",
    color: Colors.cyan,
  ),
  const Planet(
    name: "Neptunus",
    desc: "Pembuat Badai",
    imagePath: "assets/planets/neptunus.png",
    details: "Neptunus adalah planet terjauh dengan angin tercepat di Tata Surya.",
    color: Colors.blueAccent,
  ),
];