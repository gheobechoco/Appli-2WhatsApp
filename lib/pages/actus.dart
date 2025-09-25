import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:appli2/models/status_model.dart';
import 'package:appli2/pages/new_status_page.dart';
import 'package:appli2/pages/status_view_page.dart';

class ActuPage extends StatefulWidget {
  const ActuPage({super.key});

  @override
  State<ActuPage> createState() => _ActuPageState();
}

class _ActuPageState extends State<ActuPage> {
  // Liste des statuts des contacts
  final List<Status> allStatus = [
    Status(
      userName: "Eddyson",
      imageUrl: "assets/images/Eddy.webp",
      timeAgo: "Il y a 20 minutes",
      hasViewed: false,
    ),
    Status(
      userName: "Tonton Dominique",
      imageUrl: "assets/images/tonton-dominique.webp",
      timeAgo: "Il y a 3 heures",
      hasViewed: false,
    ),
    Status(
      userName: "Sarha Emma.D",
      imageUrl: "assets/images/Sarha.webp",
      timeAgo: "Il y a 1 heure",
      hasViewed: true,
    ),
    Status(
      userName: "Souvi",
      imageUrl: "assets/images/Souvi.webp",
      timeAgo: "Il y a 3 heures",
      hasViewed: false,
    ),
    Status(
      userName: "dorisca",
      imageUrl: "assets/images/dorisca.webp",
      timeAgo: "Il y a 3 heures",
      hasViewed: false,
    ),
    Status(
      userName: "Eddyson",
      imageUrl: "assets/images/Eddy.webp",
      timeAgo: "Il y a 20 minutes",
      hasViewed: false,
    ),
    Status(
      userName: "Tonton Dominique",
      imageUrl: "assets/images/tonton-dominique.webp",
      timeAgo: "Il y a 3 heures",
      hasViewed: false,
    ),
    Status(
      userName: "Sarha Emma.D",
      imageUrl: "assets/images/Sarha.webp",
      timeAgo: "Il y a 1 heure",
      hasViewed: true,
    ),
    Status(
      userName: "Souvi",
      imageUrl: "assets/images/Souvi.webp",
      timeAgo: "Il y a 3 heures",
      hasViewed: false,
    ),
    Status(
      userName: "dorisca",
      imageUrl: "assets/images/dorisca.webp",
      timeAgo: "Il y a 3 heures",
      hasViewed: false,
    ),
  ];

  // Le statut de l'utilisateur
  Status? _myStatus;
  // Chemin de l'image de profil par défaut pour "Mon statut"
  final String _myProfileImagePath = "assets/images/gheo-leo.webp";

  // Méthode pour ajouter le statut de l'utilisateur
  void _addMyStatus(XFile newImage) {
    setState(() {
      _myStatus = Status(
        userName: "Mon Statut",
        imageUrl: newImage.path,
        timeAgo: "À l'instant",
        hasViewed: false,
      );
    });
  }

  // Méthode pour marquer un statut comme vu
  void _markStatusAsViewed(Status status) {
    setState(() {
      status.hasViewed = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Crée une liste combinée pour l'affichage : "Mon statut" + autres statuts
    final List<Status> displayList = allStatus;
    
    return Scaffold(
      body: ListView.builder(
        // Un élément de plus pour "Mon statut"
        itemCount: displayList.length + 1,
        itemBuilder: (context, index) {
          // Affichage de "Mon statut" toujours en premier
          if (index == 0) {
            return ListTile(
              // Permet de voir mon statut existant, si il y en a un
              onTap: _myStatus != null
                  ? () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => StatusViewPage(
                            imagePath: _myStatus!.imageUrl,
                            userName: _myStatus!.userName,
                            timeAgo: _myStatus!.timeAgo,
                            // CORRECTION: Ajout de l'argument manquant
                            profileImagePath: _myProfileImagePath,
                          ),
                        ),
                      );
                    }
                  : null, // Si pas de statut, l'action est nulle
              leading: Stack(
                children: [
                  CircleAvatar(
                    radius: 25,
                    // Si un statut existe, on affiche l'image du statut, sinon une image par défaut
                    backgroundImage: _myStatus != null
                        ? FileImage(File(_myStatus!.imageUrl)) as ImageProvider
                        : AssetImage(_myProfileImagePath), // Utilisation du chemin par défaut
                    // Bords colorés si le statut n'est pas vu
                    child: _myStatus != null && !_myStatus!.hasViewed
                        ? Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Colors.green, width: 3),
                              shape: BoxShape.circle,
                            ),
                          )
                        : null,
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    // Bouton '+' cliquable pour ajouter un statut
                    child: GestureDetector(
                      onTap: () async {
                        final XFile? selectedImage = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const NewStatusPage()),
                        );
                        if (selectedImage != null) {
                          _addMyStatus(selectedImage);
                        }
                      },
                      child: const CircleAvatar(
                        radius: 10,
                        backgroundColor: Colors.green,
                        child: Icon(Icons.add, size: 15, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
              title: const Text("Mon statut"),
              subtitle: _myStatus != null
                  ? Text(_myStatus!.timeAgo)
                  : const Text("Appuyez pour ajouter un statut"),
            );
          }
          
          // Affichage des autres statuts
          final statut = displayList[index - 1]; // Ajuste l'index
          return ListTile(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => StatusViewPage(
                    imagePath: statut.imageUrl,
                    userName: statut.userName,
                    timeAgo: statut.timeAgo,
                    // CORRECTION: Ajout de l'argument manquant
                    profileImagePath: statut.imageUrl,
                  ),
                ),
              ).then((_) {
                _markStatusAsViewed(statut);
              });
            },
            leading: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                border: Border.all(
                  color: statut.hasViewed ? Colors.grey : Colors.green,
                  width: 3,
                ),
                shape: BoxShape.circle,
              ),
              child: CircleAvatar(
                radius: 25,
                backgroundImage: statut.imageUrl.startsWith('assets')
                    ? AssetImage(statut.imageUrl) as ImageProvider
                    : FileImage(File(statut.imageUrl)) as ImageProvider,
              ),
            ),
            title: Text(statut.userName),
            subtitle: Text(statut.timeAgo),
          );
        },
      ),
    );
  }
}