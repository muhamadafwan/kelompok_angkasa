import 'dart:ui';
import 'package:flutter/material.dart';
import '../models/planet_data.dart';

class PlanetCard extends StatelessWidget {
  final Planet planet;
  final bool isSelected;
  final VoidCallback onTap;

  const PlanetCard({
    super.key,
    required this.planet,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenSize = MediaQuery.of(context).size;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
        width: isSelected ? screenSize.width : 140,
        height: isSelected ? screenSize.height : 300,
        margin: EdgeInsets.symmetric(horizontal: isSelected ? 0 : 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.black.withOpacity(0.8) : Colors.transparent,
          borderRadius: BorderRadius.circular(isSelected ? 0 : 30),
        ),
        child: isSelected 
            ? _buildFullScreenDetail(context) 
            : _buildCompactView(),
      ),
    );
  }

  Widget _buildCompactView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildPlanetImage(120),
        const SizedBox(height: 20),
        Text(
          planet.name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
          ),
        ),
        Text(
          planet.desc,
          style: TextStyle(color: planet.color.withOpacity(0.8), fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildFullScreenDetail(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: const Icon(Icons.close, color: Colors.white, size: 30),
                  onPressed: onTap,
                ),
              ),
              _buildPlanetImage(280),
              const SizedBox(height: 30),
              Text(
                planet.name.toUpperCase(),
                style: TextStyle(
                  color: planet.color,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                planet.desc,
                style: const TextStyle(color: Colors.white70, fontSize: 20),
              ),
              const SizedBox(height: 30),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  planet.details,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 18, height: 1.6),
                ),
              ),
              const SizedBox(height: 50),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPlanetImage(double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: planet.color.withOpacity(0.3),
            blurRadius: isSelected ? 50 : 20,
            spreadRadius: isSelected ? 10 : 2,
          ),
        ],
      ),
      child: Image.asset(
        planet.imagePath,
        fit: BoxFit.contain,
      ),
    );
  }
}