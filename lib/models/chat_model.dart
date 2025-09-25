import 'package:appli2/models/call_model.dart';

class Chat {
  final String name;
  final String imageUrl; 
  final String lastMessage;
  final String timestamp;
  final String? status;
  final String? phoneNumber;
  final List<CallEntry>? callHistory;

  Chat({
    required this.name,
    required this.imageUrl,
    required this.lastMessage,
    required this.timestamp,
    this.status,
    this.phoneNumber,
    this.callHistory,
  });
}

final List<Chat> dummyChats = [
   Chat(
    name: "Be-Miel",
    lastMessage: "Merci Bechoco.",
    timestamp: "10:25",
    imageUrl: "assets/images/be-miel.webp",
    status: "Occupé",
    phoneNumber: "066333333",
  ),
  Chat(
    name: "Papa Jules Ntchanzou",
    lastMessage: "Salut, comment ça va ?",
    timestamp: "10:30",
    imageUrl: "assets/images/papa_jules.webp",
    status: "Au travail",
    phoneNumber: "066444444",
  ),
  Chat(
    name: "Gheo Bechoco",
    lastMessage: "Salut, comment ça va ?",
    timestamp: "10:30",
    imageUrl: "assets/images/gheodalia5.webp",
    status: "En ligne",
    phoneNumber: "066000000",
    callHistory: [
      CallEntry(type: CallType.missed, time: "Hier, 15:38"),
      CallEntry(type: CallType.outgoing, time: "Hier, 10:00"),
    ],
  ),
  Chat(
    name: "Tonton-Dominique",
    lastMessage: "Merci Bechoco.",
    timestamp: "10:25",
    imageUrl: "assets/images/tonton-dominique.webp",
    status: "Occupé",
    phoneNumber: "066333333",
  ),
  Chat(
    name: "Souvi",
    lastMessage: "Salut, comment ça va ?",
    timestamp: "10:30",
    imageUrl: "assets/images/Souvi.webp",
    status: "Au travail",
    phoneNumber: "066444444",
  ),
  Chat(
    name: "Emmanuelle",
    lastMessage: "Salut, comment ça va ?",
    timestamp: "10:30",
    imageUrl: "assets/images/smeb.webp",
    status: "En ligne",
    phoneNumber: "066000000",
    callHistory: [
      CallEntry(type: CallType.missed, time: "Hier, 15:38"),
      CallEntry(type: CallType.outgoing, time: "Hier, 10:00"),
    ],
  ),
  Chat(
    name: "Berlycia",
    lastMessage: "Salut, comment ça va ?",
    timestamp: "10:30",
    imageUrl: "assets/images/berlycia.webp",
    status: "En ligne",
    phoneNumber: "066000000",
    callHistory: [
      CallEntry(type: CallType.missed, time: "Hier, 15:38"),
      CallEntry(type: CallType.outgoing, time: "Hier, 10:00"),
    ],
  ),
  Chat(
    name: "Be-Love",
    lastMessage: "J'ai bien reçu le projet.",
    timestamp: "10:25",
    imageUrl: "assets/images/gheo-raps2.webp",
    status: "Hors ligne",
    phoneNumber: "066111111",
    callHistory: [
      CallEntry(type: CallType.incoming, time: "Aujourd'hui, 09:15"),
    ],
  ),
  Chat(
    name: "ESN",
    lastMessage: "Salut, Monsieur Mouelet ?",
    timestamp: "10:30",
    imageUrl: "assets/images/ESN.webp",
    status: "3 participants",
    phoneNumber: "066222222",
  ),
  Chat(
    name: "Sarha Emmanuelle",
    lastMessage: "Merci Bechoco.",
    timestamp: "10:25",
    imageUrl: "assets/images/Sarha.webp",
    status: "Occupé",
    phoneNumber: "066333333",
  ),
  Chat(
    name: "Taty Rosie",
    lastMessage: "J'ai bien reçu le document.",
    timestamp: "10:25",
    imageUrl: "assets/images/Rosie.webp",
    status: "Hors ligne",
    phoneNumber: "066111111",
    callHistory: [
      CallEntry(type: CallType.incoming, time: "Aujourd'hui, 09:15"),
    ],
  ),
  Chat(
    name: "Tle B1",
    lastMessage: "Salut, comment ça va ?",
    timestamp: "10:30",
    imageUrl: "assets/images/raps.webp",
    status: "3 participants",
    phoneNumber: "066222222",
  ),
  Chat(
    name: "Be-Miel",
    lastMessage: "Merci Bechoco.",
    timestamp: "10:25",
    imageUrl: "assets/images/be-miel.webp",
    status: "Occupé",
    phoneNumber: "066333333",
  ),
  Chat(
    name: "Menie-Michel",
    lastMessage: "Merci Bechoco.",
    timestamp: "10:25",
    imageUrl: "assets/images/michel.webp",
    status: "Occupé",
    phoneNumber: "066333333",
  ),
  Chat(
    name: "Meme",
    lastMessage: "J'ai bien reçu le document.",
    timestamp: "10:25",
    imageUrl: "assets/images/meme.webp",
    status: "Hors ligne",
    phoneNumber: "066111111",
    callHistory: [
      CallEntry(type: CallType.incoming, time: "Aujourd'hui, 09:15"),
    ],
  ),
  Chat(
    name: "Maman",
    lastMessage: "Salut, comment ça va ?",
    timestamp: "10:30",
    imageUrl: "assets/images/maman.webp",
    status: "3 participants",
    phoneNumber: "066222222",
  ),
  Chat(
    name: "Jeremie-Bonheur",
    lastMessage: "Merci Bechoco.",
    timestamp: "10:25",
    imageUrl: "assets/images/jeremie.webp",
    status: "Occupé",
    phoneNumber: "066333333",
  ),
];