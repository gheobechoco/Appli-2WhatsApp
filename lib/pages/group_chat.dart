// Dans lib/pages/group_chat.dart

import 'package:flutter/material.dart';
import 'package:appli2/pages/new_group.dart'; // Importe la classe Contact

class GroupChatPage extends StatelessWidget {
  final String groupName;
  final List<Contact> selectedContacts;
  const GroupChatPage({
    super.key,
    required this.groupName,
    required this.selectedContacts,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(groupName),
      ),
      body: Center(
        child: Text(
          'Bienvenue dans le groupe "$groupName" !',
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}