// Dans lib/pages/create_group.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:appli2/pages/new_group.dart'; // Importe la classe Contact
import 'package:appli2/pages/group_chat.dart'; // Nouvelle page à créer

class CreateGroupPage extends StatefulWidget {
  final List<Contact> selectedContacts;
  const CreateGroupPage({super.key, required this.selectedContacts});

  @override
  State<CreateGroupPage> createState() => _CreateGroupPageState();
}

class _CreateGroupPageState extends State<CreateGroupPage> {
  final TextEditingController _groupNameController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  File? _profileImage;
  bool _canCreateGroup = false;

  final ImagePicker _picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _groupNameController.addListener(_updateCreateButtonState);
  }

  @override
  void dispose() {
    _groupNameController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  // Met à jour l'état du bouton de création en fonction du champ de texte.
  void _updateCreateButtonState() {
    setState(() {
      _canCreateGroup = _groupNameController.text.trim().isNotEmpty;
    });
  }

  // Ouvre la caméra pour prendre une photo ou la galerie pour en choisir une.
  Future<void> _pickImage() async {
    final XFile? pickedFile = await _picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      setState(() {
        _profileImage = File(pickedFile.path);
      });
    }
  }

  void _toggleEmojiKeyboard() {
    // Logique pour basculer le clavier emoji
    if (_focusNode.hasFocus){
      _focusNode.unfocus();
    }else{
      _focusNode.requestFocus; 
    }
  }

  // Gère la création du groupe et la navigation vers la page de discussion.
  void _createGroup() {
    final groupName = _groupNameController.text.trim();
    if (groupName.isEmpty) {
      // Gérer le cas où le nom du groupe est vide
      return;
    }

    // Ici, tu peux ajouter la logique pour créer le groupe (API, base de données, etc.)

    // Redirection vers la page de discussion du groupe
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => GroupChatPage(
          groupName: groupName,
          selectedContacts: widget.selectedContacts,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nouveau groupe'),
        actions: [
          // Bouton de validation pour créer le groupe
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _canCreateGroup ? _createGroup : null,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: _pickImage,
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.grey,
                        backgroundImage: _profileImage != null ? FileImage(_profileImage!) : null,
                        child: _profileImage == null ? const Icon(Icons.camera_alt, color: Colors.white) : null,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.add_a_photo, size: 16, color: Colors.green),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: TextField(
                    controller: _groupNameController,
                    focusNode: _focusNode, 
                    decoration: InputDecoration(
                      hintText: 'Nom du groupe (facultatif)',
                      enabledBorder: UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.green.shade400),
                      ),
                      focusedBorder: const UnderlineInputBorder(
                        borderSide: BorderSide(color: Colors.green),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _toggleEmojiKeyboard,
                  child: const Icon(Icons.emoji_emotions_outlined),
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 16),
            Text(
              'Membres : ${widget.selectedContacts.length + 1}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: widget.selectedContacts.length,
                itemBuilder: (context, index) {
                  final contact = widget.selectedContacts[index];
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: AssetImage(contact.imagePath),
                    ),
                    title: Text(contact.name),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: _canCreateGroup
          ? FloatingActionButton(
              onPressed: _createGroup,
              backgroundColor: Colors.green,
              child: const Icon(Icons.check),
            )
          : null,
    );
  }
}