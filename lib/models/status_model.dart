

class Status {
  final String userName;
  final String imageUrl;
  final String timeAgo;
   bool hasViewed; // Indique si l'utilisateur a déjà vu le statut

  Status({
    required this.userName,
    required this.imageUrl,
    required this.timeAgo,
    this.hasViewed = false, // Valeur par défaut
  });
}