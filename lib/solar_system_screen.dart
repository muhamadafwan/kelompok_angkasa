import 'package:flutter/material.dart';
import 'models/planet_data.dart';
import 'widgets/planet_card.dart';

class SolarSystemScreen extends StatefulWidget {
  const SolarSystemScreen({super.key});

  @override
  State<SolarSystemScreen> createState() => _SolarSystemScreenState();
}

class _SolarSystemScreenState extends State<SolarSystemScreen> {
  int _selectedIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _selectedIndex != -1 ? null : AppBar( // Sembunyikan AppBar jika planet sedang Full Screen
        title: const Text("Susunan Tata Surya", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Stack(
        children: [
          // Background Gradient Luar Angkasa
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF000000), Color(0xFF0B0F19), Color(0xFF1B263B)],
              ),
            ),
          ),

          // Barisan Planet yang bisa di-scroll
          Center(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: List.generate(planetList.length, (index) {
                  return PlanetCard(
                    planet: planetList[index],
                    isSelected: false, 
                    onTap: () {
                      setState(() {
                        _selectedIndex = index;
                      });
                    },
                  );
                }),
              ),
            ),
          ),

          // Lapisan Full Screen jika ada planet yang dipilih
          if (_selectedIndex != -1)
            Positioned.fill(
              child: PlanetCard(
                planet: planetList[_selectedIndex],
                isSelected: true,
                onTap: () {
                  setState(() {
                    _selectedIndex = -1;
                  });
                },
              ),
            ),
        ],
      ),
    );
  }
}