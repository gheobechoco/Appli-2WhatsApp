// lib/pages/chat_page.dart

import 'package:flutter/material.dart';
import 'package:appli2/models/chat_model.dart';
import 'package:appli2/models/message_model.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:flutter/foundation.dart' as foundation;
import 'package:appli2/pages/video_call_page.dart';
import 'package:appli2/pages/calling_page.dart';

class ChatPage extends StatefulWidget {
  final Chat chat;

  const ChatPage({super.key, required this.chat});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();
  bool isEmojiPickerVisible = false;

  final List<Message> dummyMessages = [
    Message(
      text:
          "celà au directeur général ,et après son appréciation on sera recontacté",
      isSentByMe: false,
      time: "10:45",
    ),
    Message(text: "On mets celà on prière", isSentByMe: true, time: "10:46"),
    Message(
      text:
          "J étais mardi avec mon associer ,on avait encore réunion avec I e/s , on a eu a concevoir I devis pour le site j ai expliqu...",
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
    Message(text: "On mets celà on prière", isSentByMe: false, time: "13:17"),
    Message(text: "Amen amen amen", isSentByMe: true, time: "13:17"),
  ];

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      if (_focusNode.hasFocus) {
        setState(() {
          isEmojiPickerVisible = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _sendMessage() {
    if (_messageController.text.isNotEmpty) {
      setState(() {
        dummyMessages.add(
          Message(
            text: _messageController.text,
            isSentByMe: true,
            time: "Maintenant",
          ),
        );
      });
      _messageController.clear();
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(backgroundImage: AssetImage(widget.chat.imageUrl)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(widget.chat.name),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.videocam),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => VideoCallPage(
                    contactName: widget.chat.name,
                    contactImage: widget.chat.imageUrl,
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 10),
          IconButton(
            icon: const Icon(Icons.call),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CallingPage(
                    contactName: widget.chat.name,
                    contactImage: widget.chat.imageUrl,
                  ),
                ),
              );
            },
          ),
          const SizedBox(width: 10),
          const Icon(Icons.more_vert),
          const SizedBox(width: 10),
        ],
      ),
      // Ajout du fond d'écran
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/images/fond_ecran.webp'), // Mettez à jour ce chemin si nécessaire
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                itemCount: dummyMessages.length,
                itemBuilder: (context, index) {
                  final message = dummyMessages[index];
                  return Align(
                    alignment: message.isSentByMe
                        ? Alignment.centerRight
                        : Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(12.0),
                      margin: const EdgeInsets.symmetric(
                        vertical: 4.0,
                        horizontal: 8.0,
                      ),
                      decoration: BoxDecoration(
                        color: message.isSentByMe
                            ? Colors.green[900]
                            : Colors.grey[800],
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Text(
                        message.text,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                  );
                },
              ),
            ),
            _buildInputBar(),
            Offstage(
              offstage: !isEmojiPickerVisible,
              child: SizedBox(
                height: 250,
                child: EmojiPicker(
                  onEmojiSelected: (category, emoji) {
                    _messageController.text += emoji.emoji;
                  },
                  onBackspacePressed: () {
                    if (_messageController.text.isNotEmpty) {
                      _messageController.text = _messageController.text
                          .substring(0, _messageController.text.length - 1);
                    }
                  },
                  textEditingController: _messageController,
                  config: Config(
                    height: 256,
                    checkPlatformCompatibility: true,
                    emojiViewConfig: EmojiViewConfig(
                      emojiSizeMax: 28 *
                          (foundation.defaultTargetPlatform ==
                                  TargetPlatform.iOS
                              ? 1.20
                              : 1.0),
                      columns: 7,
                      buttonMode: ButtonMode.MATERIAL,
                    ),
                    categoryViewConfig: const CategoryViewConfig(
                      initCategory: Category.RECENT,
                      indicatorColor: Colors.green,
                      iconColor: Colors.grey,
                      iconColorSelected: Colors.green,
                      backspaceColor: Colors.green,
                    ),
                    skinToneConfig: const SkinToneConfig(
                      indicatorColor: Colors.grey,
                    ),
                    bottomActionBarConfig: const BottomActionBarConfig(
                      showBackspaceButton: true,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      color: Colors.black,
      child: Row(
        children: [
          IconButton(
            icon: Icon(
              isEmojiPickerVisible
                  ? Icons.keyboard
                  : Icons.emoji_emotions_outlined,
              color: Colors.grey,
            ),
            onPressed: () {
              if (isEmojiPickerVisible) {
                _focusNode.requestFocus();
              } else {
                _focusNode.unfocus();
              }
              setState(() {
                isEmojiPickerVisible = !isEmojiPickerVisible;
              });
            },
          ),
          Expanded(
            child: TextField(
              controller: _messageController,
              focusNode: _focusNode,
              onTap: () {
                if (isEmojiPickerVisible) {
                  setState(() {
                    isEmojiPickerVisible = false;
                  });
                }
              },
              decoration: InputDecoration(
                hintText: "Message...",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(25.0),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: Colors.grey[800],
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 10.0,
                ),
              ),
              style: const TextStyle(color: Colors.white),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.send, color: Colors.green),
            onPressed: _sendMessage,
          ),
        ],
      ),
    );
  }
}