import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/mushroom.dart';
import '../services/image_service.dart';

class MushroomDetailScreen extends StatelessWidget {
  final Mushroom mushroom;

  const MushroomDetailScreen({super.key, required this.mushroom});

  Color _getEdibilityColor(MushroomEdibility edibility) {
    switch (edibility) {
      case MushroomEdibility.edible:
        return Colors.green;
      case MushroomEdibility.inedible:
        return Colors.orange;
      case MushroomEdibility.poisonous:
        return Colors.red;
      case MushroomEdibility.deadly:
        return Colors.black;
    }
  }

  IconData _getEdibilityIcon(MushroomEdibility edibility) {
    switch (edibility) {
      case MushroomEdibility.edible:
        return Icons.restaurant;
      case MushroomEdibility.inedible:
        return Icons.thumb_down;
      case MushroomEdibility.poisonous:
        return Icons.warning;
      case MushroomEdibility.deadly:
        return Icons.dangerous;
    }
  }

  String _getEdibilityLabel(MushroomEdibility edibility) {
    switch (edibility) {
      case MushroomEdibility.edible:
        return 'Jadalny';
      case MushroomEdibility.inedible:
        return 'Niejadalny';
      case MushroomEdibility.poisonous:
        return 'Trujący';
      case MushroomEdibility.deadly:
        return 'Śmiertelnie trujący';
    }
  }

  @override
  Widget build(BuildContext context) {
    final edibilityColor = _getEdibilityColor(mushroom.edibility);

    return Scaffold(
      appBar: AppBar(
        title: Text(mushroom.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FutureBuilder<File?>(
              future: ImageService().getOrDownloadImage(mushroom.id, mushroom.imageUrl),
              builder: (context, snapshot) {
                if (snapshot.hasData && snapshot.data != null) {
                  return Image.file(
                    snapshot.data!,
                    width: double.infinity,
                    height: 250,
                    fit: BoxFit.cover,
                    gaplessPlayback: true,
                  );
                } else {
                  return Container(
                    height: 250,
                    color: Colors.grey[200],
                    child: const Center(
                      child: Icon(Icons.image, size: 50, color: Colors.grey),
                    ),
                  );
                }
              },
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              color: edibilityColor.withOpacity(0.1),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(_getEdibilityIcon(mushroom.edibility), color: edibilityColor, size: 32),
                  const SizedBox(width: 12),
                  Text(
                    _getEdibilityLabel(mushroom.edibility).toUpperCase(),
                    style: TextStyle(
                      color: edibilityColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow(Icons.category, 'Rodzina', mushroom.family),
                  _buildInfoRow(Icons.calendar_month, 'Występowanie', mushroom.season.join(', ')),
                  _buildInfoRow(Icons.forest, 'Siedlisko', mushroom.habitat.join(', ')),
                  const Divider(height: 32),
                  Text(
                    'Opis:',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(mushroom.description, style: const TextStyle(fontSize: 16)),
                  const SizedBox(height: 16),
                  Text(
                    'Cechy:',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  ...mushroom.characteristics.map((c) => ListTile(
                        leading: const Icon(Icons.check, color: Colors.green),
                        title: Text(c),
                        contentPadding: EdgeInsets.zero,
                        dense: true,
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: Colors.grey[600]),
          const SizedBox(width: 8),
          Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}
