import 'dart:convert';

class Harvest {
  final int? id;
  final String mushroomName;
  final String description;
  final List<String> imagePaths;
  final double latitude;
  final double longitude;
  final DateTime date;

  Harvest({
    this.id,
    required this.mushroomName,
    required this.description,
    required this.imagePaths,
    required this.latitude,
    required this.longitude,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'mushroomName': mushroomName,
      'description': description,
      'imagePath': jsonEncode(imagePaths), // Store as JSON string in the existing column
      'latitude': latitude,
      'longitude': longitude,
      'date': date.toIso8601String(),
    };
  }

  factory Harvest.fromMap(Map<String, dynamic> map) {
    List<String> paths = [];
    if (map['imagePath'] != null && map['imagePath'].toString().isNotEmpty) {
      try {
        // Try to decode as JSON list
        var decoded = jsonDecode(map['imagePath']);
        if (decoded is List) {
          paths = List<String>.from(decoded);
        } else {
          // If it's not a list (maybe legacy single path), treat as single item
          paths = [map['imagePath'].toString()];
        }
      } catch (e) {
        // If json decode fails, assume it's a legacy single path string
        paths = [map['imagePath'].toString()];
      }
    }

    return Harvest(
      id: map['id'],
      mushroomName: map['mushroomName'],
      description: map['description'],
      imagePaths: paths,
      latitude: map['latitude'],
      longitude: map['longitude'],
      date: DateTime.parse(map['date']),
    );
  }
  
  // Helper to get the main image (first one) or empty string
  String get imagePath => imagePaths.isNotEmpty ? imagePaths.first : '';
  
  String get mainImagePath => imagePaths.isNotEmpty ? imagePaths.first : '';
}
