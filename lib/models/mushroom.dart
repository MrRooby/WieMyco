enum MushroomEdibility {
  edible,   // Jadalny
  inedible, // Niejadalny
  poisonous, // Trujący
  deadly,   // Śmiertelnie trujący
}

class Mushroom {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final List<String> characteristics;
  
  // Nowe pola
  final MushroomEdibility edibility;
  final String family; // np. Borowikowate, Blaszkowe
  final List<String> season; // np. Lato, Jesień
  final List<String> habitat; // np. Lasy iglaste, Brzozy

  Mushroom({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.characteristics,
    required this.edibility,
    required this.family,
    required this.season,
    required this.habitat,
  });
}
