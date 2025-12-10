import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:crypto/crypto.dart';

void main() async {
  final file = File('mushroom_urls.json');
  final jsonString = await file.readAsString();
  final Map<String, dynamic> rawUrls = jsonDecode(jsonString);
  final Map<String, String> correctUrls = {};

  for (var entry in rawUrls.entries) {
    final id = entry.key;
    String guessedUrl = entry.value;
    Uri uri = Uri.parse(guessedUrl);
    String lastSegment = uri.pathSegments.last; // 640px-Imleria_badia_E.jpg
    String filename = lastSegment.substring(6); // Imleria_badia_E.jpg
    
    // Calculate MD5
    var bytes = utf8.encode(filename);
    var digest = md5.convert(bytes);
    String hash = digest.toString();
    String a = hash.substring(0, 1);
    String ab = hash.substring(0, 2);
    
    String newUrl = 'https://upload.wikimedia.org/wikipedia/commons/thumb/$a/$ab/$filename/640px-$filename';
    
    print('ID $id: Checking $newUrl');
    
    try {
      final response = await http.head(Uri.parse(newUrl));
      if (response.statusCode == 200) {
        print('ID $id: OK');
        correctUrls[id] = newUrl;
      } else {
        print('ID $id: FAILED (${response.statusCode})');
      }
    } catch (e) {
      print('ID $id: ERROR - $e');
    }
  }
  
  await File('mushroom_urls_corrected.json').writeAsString(jsonEncode(correctUrls));
}
