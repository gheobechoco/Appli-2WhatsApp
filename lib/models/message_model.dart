class Message {
  final String text;
  final bool isSentByMe;
  final String time;

  Message({
    required this.text,
    required this.isSentByMe,
    required this.time,
  });
}

// Liste factice de messages pour la conversation
final List<Message> dummyMessages = [
  Message(
    text: "cela au directeur général ,et après son appréciation on sera recontacté",
    isSentByMe: false,
    time: "10:45",
  ),
  Message(
    text: "On mets cela on prière",
    isSentByMe: true,
    time: "10:46",
  ),
  Message(
    text: "J étais mardi avec mon associer ,on avait encore réunion avec I e/s , on a eu a concevoir I devis pour le site j ai expliqu...",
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
  Message(
    text: "On mets cela on prière",
    isSentByMe: false,
    time: "13:17",
  ),
  Message(
    text: "Amen amen amen",
    isSentByMe: true,
    time: "13:17",
  ),
];