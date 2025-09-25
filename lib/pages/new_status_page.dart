import 'dart:typed_data';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_manager/photo_manager.dart';
import 'package:permission_handler/permission_handler.dart';

class NewStatusPage extends StatefulWidget {
  const NewStatusPage({super.key});
  
  @override
  State<NewStatusPage> createState() => _NewStatusPageState();
}

class _NewStatusPageState extends State<NewStatusPage> {
  final ImagePicker _picker = ImagePicker(); 
  XFile? _image;
  List<AssetEntity>? _media;

  @override
  void initState() {
    super.initState();
    _getImagesFromGallery();
  }

  Future<void> _getImagesFromGallery() async {
    final permission = await Permission.photos.request();
    
    if (permission.isGranted) {
      try {
        final List<AssetPathEntity> albums = await PhotoManager.getAssetPathList(
          type: RequestType.image,
          onlyAll: true,
        );
        
        if (albums.isNotEmpty) {
          final List<AssetEntity> assets = await albums.first.getAssetListPaged(
            page: 0,
            size: 50,
          );
          
          setState(() {
            _media = assets;
          });
        }
      } catch (e) {
        debugPrint("Erreur lors du chargement de la galerie: $e");
      }
    }
  }

  Future<void> _takePhotoWithCamera() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera);
    if (photo != null) {
      setState(() {
        _image = photo; 
      });
      debugPrint("Photo prise par la camera: ${_image!.path}");
    }
  }

  Future<void> _pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _image = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final mediaList = _media;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Ajouter un Statut"), 
        actions: [
          IconButton(
            icon: const Icon(Icons.close), 
            onPressed: () => Navigator.of(context).pop(), 
          ),
        ],
      ), 
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0), 
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround, 
                children: [
                  const Column(children: [Icon(Icons.text_fields), Text("Texte")]),
                  const Column(children: [Icon(Icons.draw), Text("Composition")]),
                  const Column(children: [Icon(Icons.mic), Text("Vocal")]),
                  GestureDetector(
                    onTap: _pickImageFromGallery,
                    child: const Column(children: [Icon(Icons.photo_library), Text("Galerie")]),
                  ),
                  GestureDetector(
                    onTap: _takePhotoWithCamera,
                    child: const Column(children: [Icon(Icons.camera_alt), Text("Caméra")]),
                  ),
                ], 
              ), 
            ), 
            
            const Divider(),

            if (_image != null)
              Container(
                height: 200,
                width: double.infinity,
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  image: DecorationImage(
                    image: FileImage(File(_image!.path)),
                    fit: BoxFit.cover,
                  ),
                ), 
              ),

            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text("Récents", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              ),
            ),

            if (mediaList == null)
              const Center(child: CircularProgressIndicator())
            else if (mediaList.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text("Aucune image trouvée"),
              )
            else
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(), 
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 4.0,
                  mainAxisSpacing: 4.0,
                ),
                itemCount: mediaList.length + 1, // Ajout pour le bouton de la caméra
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return InkWell(
                      onTap: _takePhotoWithCamera,
                      child: Container(
                        color: Colors.grey[200],
                        child: const Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.camera_alt, size: 40),
                            SizedBox(height: 8),
                            Text("Caméra", textAlign: TextAlign.center),
                          ],
                        ),
                      ),
                    );
                  }
                  
                  final asset = mediaList[index - 1];
                  return FutureBuilder<Uint8List?>(
                    future: asset.thumbnailData,
                    builder: (context, snapshot) {
                      if (snapshot.hasData && snapshot.data != null) {
                        return InkWell(
                          onTap: () async {
                            final file = await asset.file;
                            if (file != null) {
                              setState(() {
                                _image = XFile(file.path);
                              });
                            }
                          },
                          child: Image.memory(
                            snapshot.data!,
                            fit: BoxFit.cover,
                          ),
                        );
                      }
                      return Container(
                        color: Colors.grey.shade300,
                        child: const Center(child: Icon(Icons.photo, size: 30)),
                      );
                    },
                  );
                },
              ),
          ],
        ),
      ),
      floatingActionButton: _image != null
          ? FloatingActionButton(
              onPressed: () {
                if (_image != null) {
                  Navigator.of(context).pop(_image); // On renvoie l'image sélectionnée
                }
              },
              child: const Icon(Icons.send),
            )
          : null,
    ); 
  }
}