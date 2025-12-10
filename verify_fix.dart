import 'package:http/http.dart' as http;
import 'lib/models/mushroom_data.dart';

void main() async {
  print('Verifying URLs in MushroomData...');
  int okCount = 0;
  int brokenCount = 0;
  
  for (var mushroom in MushroomData.mushrooms) {
    // Only check a few to be fast, or check all if fast enough.
    // Placeholders should be fast.
    try {
      final response = await http.head(Uri.parse(mushroom.imageUrl));
      if (response.statusCode == 200) {
        // print('OK: ${mushroom.id}');
        okCount++;
      } else {
        print('BROKEN: ${mushroom.id} - ${mushroom.imageUrl}');
        brokenCount++;
      }
    } catch (e) {
      print('ERROR: ${mushroom.id} - $e');
      brokenCount++;
    }
  }
  print('Verification complete. OK: $okCount, BROKEN: $brokenCount');
}
