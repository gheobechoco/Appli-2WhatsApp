// lib/pages/appel_page.dart

import 'package:flutter/material.dart';
import 'package:appli2/models/chat_model.dart';
import 'package:appli2/pages/contacts_page.dart';
import 'package:appli2/pages/call_info_page.dart';
import 'package:appli2/models/call_model.dart';
import 'package:appli2/pages/calling_page.dart';

class AppelPage extends StatelessWidget {
  const AppelPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
        itemCount: dummyChats.length,
        itemBuilder: (context, index) {
          final chat = dummyChats[index];
          final callType = index % 3 == 0
              ? CallType.missed
              : index % 3 == 1
                  ? CallType.outgoing
                  : CallType.incoming;

          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(chat.imageUrl),
            ),
            title: Text(chat.name),
            subtitle: Row(
              children: [
                Icon(
                  callType == CallType.incoming
                      ? Icons.call_received
                      : Icons.call_made,
                  color: callType == CallType.missed ? Colors.red : Colors.green,
                  size: 16,
                ),
                const SizedBox(width: 5),
                Text(chat.timestamp),
              ],
            ),
            trailing: IconButton(
              icon: const Icon(Icons.call, color: Colors.green),
              onPressed: () {
                // Redirige directement vers la page d'appel audio
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => CallingPage(
                      contactName: chat.name,
                      contactImage: chat.imageUrl,
                    ),
                  ),
                );
              },
            ),
            onTap: () {
              // Navigue vers la page d'information de l'appel pour voir les détails
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => CallInfoPage(
                    chat: chat,
                    initialCallType: callType,
                  ),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => const ContactsPage(),
            ),
          );
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.phone, color: Colors.white),
      ),
    );
  }
}