import 'package:flutter/material.dart';
import 'package:appli2/pages/chat_page.dart';
import 'package:appli2/models/chat_model.dart'; // Importation correcte du modèle Chat

class ContactsPage extends StatelessWidget {
  const ContactsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Contacts"),
      ),
      body: ListView.builder(
        itemCount: dummyChats.length,
        itemBuilder: (context, index) {
          final chat = dummyChats[index];
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(chat.imageUrl),
            ),
            title: Text(chat.name),
            subtitle: Text(chat.phoneNumber ?? "Numéro inconnu"),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ChatPage(chat: chat),
                ),
              );
            },
          );
        },
      ),
    );
  }
}