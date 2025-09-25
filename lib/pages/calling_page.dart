// lib/pages/calling_page.dart

import 'package:flutter/material.dart';

class CallingPage extends StatelessWidget {
  final String contactName;
  final String contactImage;

  const CallingPage({
    super.key,
    required this.contactName,
    required this.contactImage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Fond noir pour un look plus sombre
      body: Stack(
        children: [
          // Bouton de réduction de la page en haut à gauche
          Positioned(
            top: 40,
            left: 10,
            child: IconButton(
              icon: const Icon(Icons.keyboard_arrow_down,
                  color: Colors.white, size: 30),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Ajout du widget Hero
                Hero(
                  tag: 'contact-hero-$contactName',
                  child: CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage(contactImage),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  contactName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Appel vocal WhatsApp",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 8),
                const Text(
                  "En cours...", // Indicateur de statut
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    debugPrint("Haut-parleur activé");
                  },
                  backgroundColor: const Color.fromRGBO(30, 30, 30, 0.6),
                  child: const Icon(Icons.volume_up, color: Colors.white),
                ),
                FloatingActionButton(
                  onPressed: () {
                    debugPrint("Microphone coupé");
                  },
                  backgroundColor: const Color.fromRGBO(30, 30, 30, 0.6),
                  child: const Icon(Icons.mic_off, color: Colors.white),
                ),
                FloatingActionButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  backgroundColor: Colors.red,
                  child: const Icon(Icons.call_end, color: Colors.white),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}