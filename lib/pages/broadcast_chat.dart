// Dans lib/pages/broadcast_chat.dart

import 'package:flutter/material.dart';
import 'package:appli2/pages/new_group.dart'; // Importe la classe Contact

class BroadcastChatPage extends StatelessWidget {
  final List<Contact> selectedContacts;
  const BroadcastChatPage({
    super.key,
    required this.selectedContacts,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('${selectedContacts.length} destinataires'),
      ),
      body: Center(
        child: Text(
          'Vous pouvez maintenant envoyer des messages à ${selectedContacts.length} destinataires !',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}