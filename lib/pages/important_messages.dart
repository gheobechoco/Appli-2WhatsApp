import 'package:flutter/material.dart';

// Modèle de données simple pour un message important
// MODÈLE DE DONNÉES (avant la classe principale)
class ImportantMessage {
  final String sender;
  final String content;
  final String date;
  final String time;
  final bool isFile;
  final String imagePath;
  final String? fileType;
  final String? fileSize;

  ImportantMessage({
    required this.sender,
    required this.content,
    required this.date,
    required this.time,
    required this.imagePath, 
    this.isFile = false,
    this.fileType,
    this.fileSize,
  });
}

// Liste factice de messages importants
// DONNÉES FACTICES (après le modèle)
final List<ImportantMessage> dummyImportantMessages = [
  ImportantMessage(
    sender: 'College et Lycee RAPONDA',
    content: 'Ceci est mon portfolio fait a partir de react et Vite...',
    date: '04/09/2025',
    time: '03:10',
    imagePath: 'assets/images/raps.webp',
  ),
  ImportantMessage(
    sender: 'Tle-b1 girls',
    content: 'Bonne chance pour le Bac',
    date: '04/06/2023',
    time: '13:46',
    imagePath: 'assets/images/Tle-b1 girls.webp',
    isFile: true,
    fileType: 'Vidéo',
  ),
  ImportantMessage(
    sender: 'Vous',
    content: 'ESN.pdf',
    date: '04/09/2025',
    time: '14:29',
    imagePath: 'assets/images/gheo-raps.webp',
    isFile: true,
    fileType: 'PDF',
    fileSize: '332 ko',
  ),
];
class ImportantMessagePage extends StatelessWidget {
  const ImportantMessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Messages Importants'),
      ),
      body: ListView.builder(
        itemCount: dummyImportantMessages.length,
        itemBuilder: (context, index){
          final message = dummyImportantMessages[index]; 
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children : [
                CircleAvatar(
                  radius: 20, 
                  backgroundImage:AssetImage(message.imagePath),
                  onBackgroundImageError: (exception, stackTrace) {
    // Cette fonction sera appelée si l'image n'est pas trouvée
    debugPrint("❌ Image non trouvée: ${message.imagePath}");
  },
                ), 
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message.sender, 
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ), 
                      const SizedBox(height: 4), 
                      Text(
                        message.content, 
                        style: TextStyle(fontSize: 14), 
                      ), 
                      if (message.isFile) ...[
                      const SizedBox(height: 4),
                      Text(
                      '${message.fileSize ?? ''} ${message.fileType}',
                       style: TextStyle(
                       color: Colors.grey.shade600,
                      fontSize: 12,
                      ),
                      ),
                      ],
                    ],
                    ),
                    ), 
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        const Icon(
                          Icons.star, 
                          color: Colors.amber
                          ), 
                        const SizedBox(height: 8),
                        Text(
                          message.date, 
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),
                        ), 
                        const SizedBox(height: 4), 
                        Text(
                          message.time, 
                          style: TextStyle(
                            color: Colors.grey.shade600,
                            fontSize: 12,
                          ),

                        ), 
                      ],
                    ),
              ], 
            ), 
            ); 
        },
      ),
    );
  }
}