import 'dart:io';
// ignore_for_file: avoid_print

void main() {
  // 1. Dossier où sont stockées tes images
  final assetsDir = Directory("assets/images");

  if (!assetsDir.existsSync()) {
    print("❌ Le dossier assets/images n'existe pas !");
    return;
  }

  // 2. Récupérer toutes les images disponibles physiquement
  final existingAssets = assetsDir
      .listSync(recursive: true)
      .whereType<File>()
      .map((file) => file.path.replaceAll("\\", "/"))
      .toList();

  print("📂 Images trouvées dans assets/images/");
  for (var img in existingAssets) {
    print("   ✅ $img");
  }

  // 3. Scanner tout ton code source
  final libDir = Directory("lib");

  final usedAssets = <String>{};
  for (var file in libDir.listSync(recursive: true)) {
    if (file is File && file.path.endsWith(".dart")) {
      final content = file.readAsStringSync();
      final regex = RegExp(r'assets/images/[\w\-_\.]+\.(png|jpg|jpeg|webp)');
      for (var match in regex.allMatches(content)) {
        usedAssets.add(match.group(0)!);
      }
    }
  }

  print("\n🔍 Images utilisées dans le code :");
  for (var img in usedAssets) {
    print("   ➡️ $img");
  }

  // 4. Comparer "utilisées" vs "existantes"
  print("\n⚡ Vérification des correspondances :\n");

  for (var img in usedAssets) {
    final exists = existingAssets.any((f) => f.contains(img));
    if (!exists) {
      print("❌ Manquante : $img");
    }
  }

  print("\n✅ Vérification terminée !");
}
