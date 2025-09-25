

class Community {
  final String name;
  final String imageUrl;
  final List<Group> groups;

  Community({
    required this.name,
    required this.imageUrl,
    required this.groups,
  });
}

class Group {
  final String name;
  final String imageUrl;
  final String lastMessage;

  Group({
    required this.name,
    required this.imageUrl,
    required this.lastMessage,
  });
}