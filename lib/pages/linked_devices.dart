// Dans lib/pages/linked_devices.dart

import 'package:flutter/material.dart';

// Modèle de données simple pour les appareils connectés
class Device {
  final String name;
  final String status;
  final IconData icon;

  Device({required this.name, required this.status, required this.icon});
}

// Liste factice d'appareils connectés
final List<Device> dummyDevices = [
  Device(name: 'Windows', status: 'Dernière activité auj. à 02:57', icon: Icons.desktop_windows),
  Device(name: 'Google Chrome (Linux)', status: 'Dernière activité à 19 août, 13:13', icon: Icons.language),
  Device(name: 'Google Chrome (Linux)', status: 'Dernière activité à 10 août, 12:15', icon: Icons.language),
];

class LinkedDevicesPage extends StatelessWidget {
  const LinkedDevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Appareils connectés'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0), // Correction ici : 16.0 ou 16.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Image.asset(
                'assets/images/linked_devices_illustration.webp',
                height: 150,
              ),
              const SizedBox(height: 20),
              const Text(
                'Vous pouvez connecter d\'autres appareils à votre compte WhatsApp.',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30), // Ajout d'un SizedBox pour espacer
              TextButton(
                onPressed: () {},
                child: const Text('En savoir plus'),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text('Connecter un appareil'),
              ),
              const SizedBox(height: 40),
              const Text(
                'Statut de l\'appareil',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              // Liste des appareils connectés
              ...dummyDevices.map((device) => ListTile(
                    leading: Icon(device.icon, size: 28),
                    title: Text(device.name),
                    subtitle: Text(device.status),
                  )), // Ajout de .toList() pour corriger l'erreur
              const Divider(height: 30),
              const Text(
                'Vos messages personnels sont chiffrés de bout en bout sur tous vos appareils.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}