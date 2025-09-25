// lib/pages/status_view_page.dart

import 'package:flutter/material.dart';

class StatusViewPage extends StatelessWidget {
  final String imagePath;
  final String userName;
  final String timeAgo;
  final String profileImagePath; // Nouveau paramètre pour l'image de profil

  const StatusViewPage({
    super.key,
    required this.imagePath,
    required this.userName,
    required this.timeAgo,
    required this.profileImagePath, // Le nouveau paramètre est requis
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // L'image du statut en plein écran
          Center(
            // CORRECTION: Utilisation de Image.asset pour les assets
            child: Image.asset(
              imagePath,
              fit: BoxFit.contain,
            ),
          ),
          // Gradient noir en haut et en bas pour améliorer la lisibilité
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black54, Colors.transparent, Colors.black54],
              ),
            ),
          ),
          // Barre de progression du statut
          const Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: LinearProgressIndicator(
              value: 1.0, // Remplacer par la progression réelle
              backgroundColor: Colors.white24,
              color: Colors.white,
            ),
          ),
          // Informations sur le statut (nom, temps)
          Positioned(
            top: 70,
            left: 16,
            child: Row(
              children: [
                CircleAvatar(
                  radius: 15,
                  // CORRECTION: Utilisation du nouveau paramètre pour l'image de profil
                  backgroundImage: AssetImage(profileImagePath),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      userName,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      timeAgo,
                      style: const TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Bouton de retour
          Positioned(
            top: 50,
            right: 16,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ),
        ],
      ),
    );
  }
}