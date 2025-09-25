// Dans lib/main.dart

import 'package:flutter/material.dart';
import 'package:appli2/pages/messages.dart';
import 'package:appli2/pages/actus.dart'; 
import 'package:appli2/pages/communautes.dart';
import 'package:appli2/pages/appels.dart';
import 'package:image_picker/image_picker.dart';
import 'package:appli2/pages/new_group.dart';
import 'package:appli2/pages/new_broadcast.dart';
import 'package:appli2/pages/linked_devices.dart'; 
import 'package:appli2/pages/important_messages.dart';
import 'package:appli2/pages/settings.dart';
// Assurez-vous que cette ligne est bien présente

void main() {
  runApp(const AppTheme());
}

// 1. Gère l'état du thème (clair/sombre).
class AppTheme extends StatefulWidget {
  const AppTheme({super.key});

  @override
  State<AppTheme> createState() => _AppThemeState();
}

class _AppThemeState extends State<AppTheme> {
  bool _isDarkMode = false;

  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorSchemeSeed: Colors.green, 
        scaffoldBackgroundColor: Colors.white, 
        brightness: Brightness.light, 
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorSchemeSeed: Colors.green, 
        scaffoldBackgroundColor: Colors.grey.shade900,
        brightness: Brightness.dark, 
        useMaterial3: true,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light,
      home: HomePage(
        toggleTheme: _toggleTheme,
        isDarkMode: _isDarkMode,
      ),
    );
  }
}

// 2. Gère la navigation, la barre de recherche et les actions.
class HomePage extends StatefulWidget {
  final VoidCallback toggleTheme;
  final bool isDarkMode;
  const HomePage({
    super.key, 
    required this.toggleTheme, 
    required this.isDarkMode,
  });

  @override
  State<HomePage> createState() => HomePageState(); 
}

class HomePageState extends State<HomePage> {
  int pageIndex = 0;
  final PageController _pageController = PageController();
  
  bool _isSearching = false; 
  final TextEditingController _searchController = TextEditingController(); 
  final ImagePicker _picker = ImagePicker();

  Future<void> _openCamera() async {
    try {
      final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
      if (photo != null) {
        debugPrint("Photo prise : ${photo.path}");
      } else {
        debugPrint("Aucune photo prise.");
      }
    } catch (e) {
      debugPrint("Erreur lors de l'ouverture de la caméra: $e");
    }
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _searchController.dispose(); 
    super.dispose();
  }

  @override 
  Widget build(BuildContext context) {
    
    // Liste dynamique des pages pour la navigation.
    final dynamicPages = [
      MessagePages(searchQuery: _searchController.text),
      const ActuPage(),
      const Communautes(),
      AppelPage(),
    ];

    return Scaffold(
      appBar: _isSearching ?
        // AppBar en mode recherche.
        AppBar(
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              setState(() {
                _isSearching = false;
                _searchController.clear();
              });
            },
          ),
          title: TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              hintText: 'Rechercher...',
              border: InputBorder.none,
            ),
            autofocus: true,
          ),
        )
      :
        // AppBar en mode normal.
        AppBar(
          title: const Text("WhatsApp"),
          actions: <Widget>[
            // Ce bouton de caméra de l'AppBar peut naviguer vers la page de statut
            // ou continuer à ouvrir la caméra directement, c'est votre choix de design.
            // Actuellement, il ouvre la caméra directement.
            IconButton(
              icon: const Icon(Icons.camera_alt_outlined),
              onPressed: () {
                _openCamera();
              },
            ),
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                setState(() {
                  _isSearching = true;
                });
              },
            ),
            IconButton(
              icon: widget.isDarkMode
                  ? const Icon(Icons.wb_sunny_outlined)
                  : const Icon(Icons.dark_mode_outlined),
              onPressed: () {
                widget.toggleTheme();
              },
            ),
            PopupMenuButton<String>(
              onSelected: (String result) {
                switch (result) {
                  case 'Nouveau groupe':
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const NewGroupPage()),
                    );
                    break;
                  case 'Nouvelle diffusion':
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const NewBroadcastPage()), 
                    ); 
                    break;
                  case 'Appareils connectés':
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const LinkedDevicesPage()), 
                    ); 
                    break;
                  case 'Messages importants':
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const ImportantMessagePage()),
                    ); 
                    break;
                  case 'Paramètres':
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const SettingsPage()), 
                    );
                    break;
                }
              },
              itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                const PopupMenuItem<String>(
                  value: 'Nouveau groupe',
                  child: Text('Nouveau groupe'),
                ),
                const PopupMenuItem<String>(
                  value: 'Nouvelle diffusion',
                  child: Text('Nouvelle diffusion'),
                ),
                const PopupMenuItem<String>(
                  value: 'Appareils connectés',
                  child: Text('Appareils connectés'),
                ),
                const PopupMenuItem<String>(
                  value: 'Messages importants',
                  child: Text('Messages importants'),
                ),
                const PopupMenuItem<String>(
                  value: 'Paramètres',
                  child: Text('Paramètres'),
                ),
              ],
            ),
          ],
        ),
      body: PageView(
        controller: _pageController,
        onPageChanged: (int index) {
          setState(() {
            pageIndex = index;
            _isSearching = false;
          });
        },
        children: dynamicPages,
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          border: Border(
            top: BorderSide(color: Colors.grey, width: 0.5)
          ), 
        ), 
        child: NavigationBar(
          selectedIndex: pageIndex, 
          onDestinationSelected: (int index){
            _pageController.animateToPage(
              index,
              duration: const Duration(milliseconds: 300),
              curve: Curves.ease,
            );
          }, 
          backgroundColor: Colors.white, 
          destinations: const [
            NavigationDestination(icon: Icon(Icons.message), label: "Message"), 
            NavigationDestination(icon: Icon(Icons.filter_tilt_shift), label: "Actu"), 
            NavigationDestination(icon: Icon(Icons.group), label: "Communaute"), 
            NavigationDestination(icon: Icon(Icons.call), label: "Appel"), 
          ]
        ), 
      ),
    );
  }
}

