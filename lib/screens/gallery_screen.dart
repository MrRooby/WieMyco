import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/harvest.dart';
import '../services/database_service.dart';

class GalleryItem {
  final String imagePath;
  final DateTime date;
  final String mushroomName;

  GalleryItem({
    required this.imagePath,
    required this.date,
    required this.mushroomName,
  });
}

enum GallerySortOption { dateDesc, dateAsc, nameAsc, nameDesc }

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  List<GalleryItem> _galleryItems = [];
  bool _isLoading = true;
  GallerySortOption _sortOption = GallerySortOption.dateDesc;

  @override
  void initState() {
    super.initState();
    _loadGalleryItems();
  }

  Future<void> _loadGalleryItems() async {
    setState(() => _isLoading = true);
    final harvests = await DatabaseService.instance.readAllHarvests();
    
    List<GalleryItem> items = [];
    for (var harvest in harvests) {
      for (var path in harvest.imagePaths) {
        items.add(GalleryItem(
          imagePath: path,
          date: harvest.date,
          mushroomName: harvest.mushroomName,
        ));
      }
    }

    setState(() {
      _galleryItems = items;
      _sortGalleryItems();
      _isLoading = false;
    });
  }

  void _sortGalleryItems() {
    switch (_sortOption) {
      case GallerySortOption.dateDesc:
        _galleryItems.sort((a, b) => b.date.compareTo(a.date));
        break;
      case GallerySortOption.dateAsc:
        _galleryItems.sort((a, b) => a.date.compareTo(b.date));
        break;
      case GallerySortOption.nameAsc:
        _galleryItems.sort((a, b) => a.mushroomName.compareTo(b.mushroomName));
        break;
      case GallerySortOption.nameDesc:
        _galleryItems.sort((a, b) => b.mushroomName.compareTo(a.mushroomName));
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Galeria'),
        backgroundColor: Colors.green,
        actions: [
          PopupMenuButton<GallerySortOption>(
            icon: const Icon(Icons.sort),
            onSelected: (GallerySortOption result) {
              setState(() {
                _sortOption = result;
                _sortGalleryItems();
              });
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<GallerySortOption>>[
              const PopupMenuItem<GallerySortOption>(
                value: GallerySortOption.dateDesc,
                child: Text('Data: od najnowszych'),
              ),
              const PopupMenuItem<GallerySortOption>(
                value: GallerySortOption.dateAsc,
                child: Text('Data: od najstarszych'),
              ),
              const PopupMenuItem<GallerySortOption>(
                value: GallerySortOption.nameAsc,
                child: Text('Nazwa: A-Z'),
              ),
              const PopupMenuItem<GallerySortOption>(
                value: GallerySortOption.nameDesc,
                child: Text('Nazwa: Z-A'),
              ),
            ],
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _galleryItems.isEmpty
              ? const Center(child: Text('Brak zdjęć w galerii.'))
              : GridView.builder(
                  padding: const EdgeInsets.all(8.0),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 4.0,
                    mainAxisSpacing: 4.0,
                  ),
                  itemCount: _galleryItems.length,
                  itemBuilder: (context, index) {
                    final item = _galleryItems[index];
                    return GestureDetector(
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (context) => Dialog(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.file(File(item.imagePath)),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Text(
                                        item.mushroomName,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.bold, fontSize: 18),
                                      ),
                                      Text(DateFormat('yyyy-MM-dd HH:mm').format(item.date)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      child: GridTile(
                        footer: GridTileBar(
                          backgroundColor: Colors.black54,
                          title: Text(
                            item.mushroomName,
                            textAlign: TextAlign.center,
                            style: const TextStyle(fontSize: 10),
                          ),
                        ),
                        child: Image.file(
                          File(item.imagePath),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              const Center(child: Icon(Icons.error)),
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}
