import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Paramètres'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.search),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Section du profil
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 30,
                    backgroundImage: AssetImage('assets/images/gheo-leo.webp'), // Remplace par ta propre image
                  ),
                  const SizedBox(width: 15),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Gheo', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        Text('Béchoco', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.qr_code_2),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(Icons.add_circle_outline),
                    onPressed: () {},
                  ),
                ],
              ),
            ),
            const Divider(),
            // Liste des options de paramètres
            ListTile(
              leading: const Icon(Icons.key),
              title: const Text('Compte'),
              subtitle: const Text('Notifications de sécurité, changer de numéro'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.lock),
              title: const Text('Confidentialité'),
              subtitle: const Text('Bloquer des contacts, messages éphémères'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.face),
              title: const Text('Avatar'),
              subtitle: const Text('Créer, modifier, photo de profil'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text('Listes'),
              subtitle: const Text('Gérer les personnes et les groupes'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.chat),
              title: const Text('Discussions'),
              subtitle: const Text('Thèmes, fonds d\'écran, historique des discussions'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.notifications),
              title: const Text('Notifications'),
              subtitle: const Text('Sonneries des messages, groupes et appels'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.storage),
              title: const Text('Stockage et données'),
              subtitle: const Text('Utilisation du réseau, téléchargement automatique'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.accessibility),
              title: const Text('Accessibilité'),
              subtitle: const Text('Augmenter le contraste, animation'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Langue de l\'application'),
              subtitle: const Text('Français (langue de l\'appareil)'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.help_outline),
              title: const Text('Aide'),
              subtitle: const Text('Centre d\'aide, nous contacter, politique de confidentialité'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.people),
              title: const Text('Inviter un contact'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.check_box),
              title: const Text('Mises à jour de l\'application'),
              onTap: () {},
            ),
            // Section Meta
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 8.0),
              child: Text(
                'Meta',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.loop, color: Colors.purple),
              title: const Text('Espace Comptes'),
              subtitle: const Text('Contrôlez votre expérience sur WhatsApp, Facebook, Instagram et plus encore.'),
              onTap: () {},
            ),
            const Padding(
              padding: EdgeInsets.fromLTRB(16.0, 24.0, 16.0, 8.0),
              child: Text(
                'Autres produits Meta',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Instagram'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.facebook),
              title: const Text('Facebook'),
              onTap: () {},
            ),
            ListTile(
              leading: const Icon(Icons.camera_roll),
              title: const Text('Threads'),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}