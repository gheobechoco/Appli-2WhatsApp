import 'package:flutter/material.dart'; 
import 'package:appli2/models/community_model.dart';
class Communautes extends StatefulWidget{
   const Communautes({super.key});
   @override
    State <Communautes> createState() => _CommunautesState(); 
}

class _CommunautesState extends State <Communautes>{
  final Community dummyCommunity = Community(
  name: "Flutter Dev",
  imageUrl: "https://miro.medium.com/v2/resize:fit:1024/1*Gxdfw19Fh7VpahlirxoZlA.jpeg",
  groups: [
    Group(
      name: "Flutter Beginners",
      imageUrl: "https://cdn.theorg.com/d0dd913f-444e-4235-9d8b-d79ebde1c2bd_medium.jpg",
      lastMessage: "Welcome to the Flutter Beginners group!",
    ),
    Group(
      name: "Flutter Beginners 2",
      imageUrl: "https://upload.wikimedia.org/wikipedia/commons/1/17/Google-flutter-logo.png",
      lastMessage: "Welcome to the Flutter Beginners 2 group!",
    ),
  ]
);
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: <Widget>[
          // Section pour la communauté principale
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(dummyCommunity.imageUrl),
              radius: 25,
            ),
            title: Text(
              dummyCommunity.name,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text("Communauté . ${dummyCommunity.groups.length} groupes"),
          ),
          Divider(height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text(
              "Groupes en ${dummyCommunity.name}",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey.shade600),
            ),
          ),
          // Section pour les groupes de la communauté
          ...dummyCommunity.groups.map((group) {
            return ListTile(
              leading: CircleAvatar(
                backgroundImage: NetworkImage(group.imageUrl),
              ),
              title: Text(group.name),
              subtitle: Text(group.lastMessage),
            );
          }),
        ],
      ),
    );
  }
}