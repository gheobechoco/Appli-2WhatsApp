// Dans lib/pages/new_group.dart

import 'package:flutter/material.dart';
import 'package:appli2/pages/create_group.dart'; // Nouvelle page à créer

// Modèle de données simple pour représenter un contact.
class Contact {
  final String name;
  final String status;
  final String imagePath;

  Contact({
    required this.name,
    required this.status,
    required this.imagePath,
  });
}

// Liste de contacts factices pour l'exemple.
final List<Contact> dummyContacts = [
  Contact(name: 'Ghëoff El Roy (vous)', status: 'Salut ! J\'utilise WhatsApp.', imagePath: 'assets/images/gheodalia5.webp'),
  Contact(name: 'Ma Mémé', status: '🥰💕', imagePath: 'assets/images/meme.webp'),
  Contact(name: '~Rosie Taty', status: 'Bien bien', imagePath: 'assets/images/berlycia.webp'),
  Contact(name: 'Maman(POG)', status: '+241 07 03 04 56', imagePath: 'assets/images/maman.webp'),
  Contact(name: 'Dorisca Cpe', status: 'Salut la de ma part', imagePath: 'assets/images/dorisca.webp'),
  Contact(name: 'Michel Esdras', status: 'Michel Esdras a réagi par', imagePath: 'assets/images/michel.webp'),
  Contact(name: 'Gheo_petite_soeur', status: '🎯', imagePath: 'assets/images/gheo-girl.webp'),
  Contact(name: 'Kryshnn\'a', status: 'Batterie faible', imagePath: 'assets/images/kryshnna.webp'),
  Contact(name: 'Johanne', status: 'Endormi-e', imagePath: 'assets/images/Tedd.webp'),
  Contact(name: 'Christa Aimer', status: 'Trust in process', imagePath: 'assets/images/christa.webp'),
  Contact(name: 'Gloire Berlycia', status: 'Josué 1:5 "Nul ne tiendra devant...', imagePath: 'assets/images/berlycia.webp'),
  Contact(name: '~Jeremie Bonheur', status: 'La vie est belle', imagePath: 'assets/images/jeremie.webp'),
];

class NewGroupPage extends StatefulWidget {
  const NewGroupPage({super.key});

  @override
  State<NewGroupPage> createState() => _NewGroupPageState();
}

class _NewGroupPageState extends State<NewGroupPage> {
  // Liste pour stocker les contacts sélectionnés
  final List<Contact> _selectedContacts = [];
  // Liste pour les contacts à afficher (filtrés par la recherche)
  List<Contact> _filteredContacts = [];

  bool _isSearching = false;
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // Initialise la liste des contacts affichés avec tous les contacts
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

  void _navigateToCreateGroup() {
    if (_selectedContacts.isNotEmpty) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => CreateGroupPage(selectedContacts: _selectedContacts),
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
              title: const Text('Nouveau groupe'),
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
              onPressed: _navigateToCreateGroup,
              backgroundColor: Colors.green,
              child: const Icon(Icons.arrow_forward),
            )
          : null,
    );
  }
}