// lib/pages/video_call_page.dart

import 'package:flutter/material.dart';

class VideoCallPage extends StatelessWidget {
  final String contactName;
  final String contactImage;

  const VideoCallPage({
    super.key,
    required this.contactName,
    required this.contactImage,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Fond noir pour un appel vidéo
      body: Stack(
        children: [
          // Image du contact en fond flouté, comme dans l'image
          Positioned.fill(
            child: Container(
              // Utilisez un Container pour la décoration
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(contactImage),
                  fit: BoxFit.cover,
                  colorFilter: ColorFilter.mode(
                    // Le colorFilter est ici
                    Colors.black.withAlpha((255 * 0.5).round()), // Remplacement de withOpacity
                    BlendMode.darken,
                  ),
                ),
              ),
            ),
          ),
          // Bouton de réduction et icônes d'action en haut
          Positioned(
            top: 40,
            left: 10,
            right: 10,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: Colors.white, size: 30),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                // Icônes de caméra et de flash
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.videocam_off,
                          color: Colors.white, size: 28),
                      onPressed: () {
                        debugPrint("Caméra désactivée");
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.flash_off,
                          color: Colors.white, size: 28),
                      onPressed: () {
                        debugPrint("Flash désactivé");
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Information sur le contact au centre
          Positioned(
            top: MediaQuery.of(context).size.height * 0.2, // Ajuster la position
            left: 0,
            right: 0,
            child: Column(
              children: [
                Hero(
                  tag: 'contact-hero-$contactName', // Correction: utilisez contactName
                  child: CircleAvatar(
                    backgroundImage: AssetImage(contactImage),
                    radius: 70, // C'est ici que l'image doit être plus grande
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
                  "Chiffré de bout en bout",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),
          // Boutons d'action en bas
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  onPressed: () {
                    debugPrint("Menu affiché");
                  },
                  backgroundColor: const Color.fromRGBO(30, 30, 30, 0.6),
                  child: const Icon(Icons.more_horiz, color: Colors.white),
                ),
                FloatingActionButton(
                  onPressed: () {
                    debugPrint("Caméra activée");
                  },
                  backgroundColor: const Color.fromRGBO(30, 30, 30, 0.6),
                  child: const Icon(Icons.videocam, color: Colors.white),
                ),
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