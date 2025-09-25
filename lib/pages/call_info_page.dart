// lib/pages/call_info_page.dart

import 'package:flutter/material.dart';
import 'package:appli2/models/chat_model.dart';
import 'package:appli2/pages/chat_page.dart';
import 'package:appli2/models/call_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:appli2/pages/video_call_page.dart';
import 'package:appli2/pages/calling_page.dart';

class CallInfoPage extends StatelessWidget {
  final Chat chat;
  final CallType initialCallType;

  const CallInfoPage({
    super.key,
    required this.chat,
    required this.initialCallType,
  });

  Future<void> _makePhoneCall(String? phoneNumber) async {
    if (phoneNumber != null && phoneNumber.isNotEmpty) {
      final Uri launchUri = Uri(
        scheme: 'tel',
        path: phoneNumber,
      );
      await launchUrl(launchUri);
    } else {
      debugPrint("Numéro de téléphone non disponible.");
    }
  }

  @override
  Widget build(BuildContext context) {
    final List<CallEntry> simulatedCallHistory = chat.callHistory ?? [
      CallEntry(type: initialCallType, time: "Hier, 15:38"),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Infos de l'appel"),
        actions: const [
          Icon(Icons.more_vert),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            // Ajout du widget Hero ici
            Hero(
              tag: 'contact-hero-${chat.name}',
              child: CircleAvatar(
                backgroundImage: AssetImage(chat.imageUrl),
                radius: 60,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              chat.name,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 5),
            Text(
              chat.phoneNumber ?? "Numéro inconnu",
              style: const TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildActionButton(
                  icon: Icons.message,
                  label: "Message",
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => ChatPage(chat: chat),
                      ),
                    );
                  },
                ),
                _buildActionButton(
                  icon: Icons.call,
                  label: "Audio",
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => CallingPage(
                          contactName: chat.name,
                          contactImage: chat.imageUrl,
                        ),
                      ),
                    );
                    _makePhoneCall(chat.phoneNumber);
                  },
                ),
                _buildActionButton(
                  icon: Icons.videocam,
                  label: "Vidéo",
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => VideoCallPage(
                          contactName: chat.name,
                          contactImage: chat.imageUrl,
                        ),
                      ),
                    );
                    debugPrint("Appel vidéo avec ${chat.name}");
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Historique des appels",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
            ),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: simulatedCallHistory.length,
              itemBuilder: (context, index) {
                final entry = simulatedCallHistory[index];
                IconData icon;
                Color color;
                String text;

                if (entry.type == CallType.missed) {
                  icon = Icons.call_missed;
                  color = Colors.red;
                  text = "Appel manqué";
                } else if (entry.type == CallType.outgoing) {
                  icon = Icons.call_made;
                  color = Colors.green;
                  text = "Appel sortant";
                } else {
                  icon = Icons.call_received;
                  color = Colors.green;
                  text = "Appel entrant";
                }

                return ListTile(
                  leading: Icon(icon, color: color),
                  title: Text(text),
                  trailing: Text(entry.time),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.grey[800],
          child: IconButton(
            icon: Icon(icon, color: Colors.green),
            onPressed: onPressed,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          label,
          style: const TextStyle(fontSize: 14, color: Colors.grey),
        ),
      ],
    );
  }
}