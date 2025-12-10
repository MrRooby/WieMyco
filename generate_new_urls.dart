import 'dart:convert';
import 'package:crypto/crypto.dart';

void main() {
  final filenames = {
    "4": "Imleria_badia_(cropped).jpg",
    "5": "2005-09-12_Suillus_luteus_cropped.jpg",
    "7": "2009-09-28_Lactarius_deliciosus_cropped.jpg",
    "8": "Gemeine_Birkenpilz_Leccinum_scabrum.jpg",
    "9": "Lion's_mane_mushroom_(25639633041).jpg",
    "10": "Tricholoma_equestre.jpg",
    "11": "Armillaria_mellea_041031w.jpg",
    "12": "Lycoperdon_perlatum_10.jpg",
    "14": "Leccinum_aurantiacum_cropped_cropped.jpg",
  };

  filenames.forEach((id, filename) {
    final digest = md5.convert(utf8.encode(filename)).toString();
    final a = digest.substring(0, 1);
    final ab = digest.substring(0, 2);
    final url = "https://upload.wikimedia.org/wikipedia/commons/thumb/$a/$ab/$filename/640px-$filename";
    print('"$id": "$url",');
  });
}
