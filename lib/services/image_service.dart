import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as path;
import '../models/mushroom_data.dart';

class ImageService {
  static final ImageService _instance = ImageService._internal();
  factory ImageService() => _instance;
  ImageService._internal();

  // Cache map to store file paths
  final Map<String, File> _localImages = {};

  Future<void> initializeImages() async {
    final directory = await getApplicationDocumentsDirectory();
    final imageDir = Directory(path.join(directory.path, 'mushroom_images'));
    
    if (!await imageDir.exists()) {
      await imageDir.create(recursive: true);
    }

    // Process mushrooms sequentially to avoid network congestion
    for (var mushroom in MushroomData.mushrooms) {
      final fileName = '${mushroom.id}.jpg';
      final file = File(path.join(imageDir.path, fileName));

      if (await file.exists()) {
        _localImages[mushroom.id] = file;
      } else {
        try {
          // Download image
          final response = await http.get(Uri.parse(mushroom.imageUrl));
          if (response.statusCode == 200) {
            await file.writeAsBytes(response.bodyBytes);
            _localImages[mushroom.id] = file;
            print('Downloaded image for ${mushroom.name}');
          } else {
            print('Failed to download image for ${mushroom.name}: ${response.statusCode}');
          }
        } catch (e) {
          print('Error downloading image for ${mushroom.name}: $e');
        }
      }
    }
  }

  File? getLocalImage(String mushroomId) {
    return _localImages[mushroomId];
  }
  
  Future<File?> getOrDownloadImage(String mushroomId, String imageUrl) async {
    if (_localImages.containsKey(mushroomId)) {
      return _localImages[mushroomId];
    }
    
    final directory = await getApplicationDocumentsDirectory();
    final imageDir = Directory(path.join(directory.path, 'mushroom_images'));
    if (!await imageDir.exists()) {
      await imageDir.create(recursive: true);
    }
    
    final fileName = '$mushroomId.jpg';
    final file = File(path.join(imageDir.path, fileName));
    
    if (await file.exists()) {
      _localImages[mushroomId] = file;
      return file;
    }
    
    try {
      final response = await http.get(Uri.parse(imageUrl));
      if (response.statusCode == 200) {
        await file.writeAsBytes(response.bodyBytes);
        _localImages[mushroomId] = file;
        return file;
      }
    } catch (e) {
      print('Error downloading: $e');
    }
    return null;
  }
}
