import 'package:flutter/material.dart';
import 'package:appli2/pages/chat_page.dart';
import 'package:appli2/models/chat_model.dart'; // Importation correcte de Chat

// Modèle de données pour un message
class Message {
  final String text;
  final bool isSentByMe;
  final String time;

  Message({
    required this.text,
    required this.isSentByMe,
    required this.time,
  });
}

// Liste factice de messages pour la conversation
final List<Message> dummyMessages = [
  Message(
    text: "celà au directeur général ,et après son appréciation on sera recontacté",
    isSentByMe: false,
    time: "10:45",
  ),
  Message(
    text: "On mets celà on prière",
    isSentByMe: true,
    time: "10:46",
  ),
  Message(
    text: "J étais mardi avec mon associer ,on avait encore réunion avec I e/s , on a eu a concevoir I devis pour le site j ai expliqu...",
    isSentByMe: false,
    time: "13:17",
  ),
  Message(
    text: "Toi aussi tu fais comme moi",
    isSentByMe: true,
    time: "13:17",
  ),
  Message(
    text: "E/S, les enfants de M. Mfoulou",
    isSentByMe: true,
    time: "13:17",
  ),
  Message(
    text: "On mets celà on prière",
    isSentByMe: false,
    time: "13:17",
  ),
  Message(
    text: "Amen amen amen",
    isSentByMe: true,
    time: "13:17",
  ),
];

class MessagePages extends StatefulWidget {
  final String searchQuery;

  const MessagePages({super.key, required this.searchQuery});

  @override
  State<MessagePages> createState() => _MessagePagesState();
}

class _MessagePagesState extends State<MessagePages> {
  @override
  Widget build(BuildContext context) {
    final filteredChats = widget.searchQuery.isEmpty
        ? dummyChats
        : dummyChats.where((chat) {
            final nameLower = chat.name.toLowerCase();
            final queryLower = widget.searchQuery.toLowerCase();
            return nameLower.contains(queryLower);
          }).toList();

    return Scaffold(
      body: ListView.separated(
        itemCount: filteredChats.length,
        separatorBuilder: (context, index) => const Divider(
          indent: 72,
        ),
        itemBuilder: (context, index) {
          final chat = filteredChats[index];
          return ListTile(
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => ChatPage(chat: chat),
                ),
              );
            },
            leading: CircleAvatar(
              backgroundImage: AssetImage(chat.imageUrl),
            ),
            title: Text(chat.name),
            subtitle: Text(chat.lastMessage),
            trailing: Text(chat.timestamp),
          );
        },
      ),
    );
  }
}