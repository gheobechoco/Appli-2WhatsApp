// Dans lib/pages/new_broadcast.dart

import 'package:flutter/material.dart';
import 'package:appli2/pages/new_group.dart'; // Importe la classe Contact
import 'package:appli2/pages/broadcast_chat.dart'; // Nouvelle page à créer

class NewBroadcastPage extends StatefulWidget {
  const NewBroadcastPage({super.key});

  @override
  State<NewBroadcastPage> createState() => _NewBroadcastPageState();
}

class _NewBroadcastPageState extends State<NewBroadcastPage> {
  final List<Contact> _selectedContacts = [];
  List<Contact> _filteredContacts = [];
  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredContacts = dummyContacts;
    _searchController.addListener(_filterContacts);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _filterContacts() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredContacts = dummyContacts;
      } else {
        _filteredContacts = dummyContacts
            .where((contact) =>
                contact.name.toLowerCase().contains(query) ||
                contact.status.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  void _toggleContactSelection(Contact contact) {
    setState(() {
      if (_selectedContacts.contains(contact)) {
        _selectedContacts.remove(contact);
      } else {
        _selectedContacts.add(contact);
      }
    });
  }

  void _createBroadcast() {
    if (_selectedContacts.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => BroadcastChatPage(
            selectedContacts: _selectedContacts,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _isSearching
          ? AppBar(
              title: TextField(
                controller: _searchController,
                decoration: const InputDecoration(
                  hintText: 'Rechercher un contact...',
                  border: InputBorder.none,
                ),
                autofocus: true,
              ),
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _isSearching = false;
                    _searchController.clear();
                  });
                },
              ),
            )
          : AppBar(
              title: const Text('Nouvelle diffusion'),
              actions: [
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    setState(() {
                      _isSearching = true;
                    });
                  },
                ),
              ],
            ),
      body: ListView.builder(
        itemCount: _filteredContacts.length,
        itemBuilder: (context, index) {
          final contact = _filteredContacts[index];
          final isSelected = _selectedContacts.contains(contact);
          return ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage(contact.imagePath),
            ),
            title: Text(contact.name),
            subtitle: Text(contact.status),
            trailing: Checkbox(
              value: isSelected,
              onChanged: (bool? newValue) {
                _toggleContactSelection(contact);
              },
            ),
            onTap: () {
              _toggleContactSelection(contact);
            },
          );
        },
      ),
      floatingActionButton: _selectedContacts.isNotEmpty
          ? FloatingActionButton(
              onPressed: _createBroadcast,
              backgroundColor: Colors.green,
              child: const Icon(Icons.check),
            )
          : null,
    );
  }
}