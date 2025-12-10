import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/mushroom.dart';
import '../models/mushroom_data.dart';
import '../services/image_service.dart';
import 'mushroom_detail_screen.dart';

class AtlasListScreen extends StatefulWidget {
  final bool isSelectionMode;

  const AtlasListScreen({super.key, this.isSelectionMode = false});

  @override
  State<AtlasListScreen> createState() => _AtlasListScreenState();
}

class _AtlasListScreenState extends State<AtlasListScreen> {
  final List<Mushroom> _mushrooms = MushroomData.mushrooms;
  List<Mushroom> _filteredMushrooms = [];
  final TextEditingController _searchController = TextEditingController();

  // Filtry
  final Set<MushroomEdibility> _selectedEdibility = {};
  final Set<String> _selectedFamilies = {};

  @override
  void initState() {
    super.initState();
    _filteredMushrooms = _mushrooms;
    _searchController.addListener(_filterMushrooms);
    // Trigger background download if needed, but we will load on demand in list
  }

  void _filterMushrooms() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredMushrooms = _mushrooms.where((mushroom) {
        final matchesSearch = mushroom.name.toLowerCase().contains(query) ||
            mushroom.characteristics.any((c) => c.toLowerCase().contains(query));
        
        final matchesEdibility = _selectedEdibility.isEmpty || 
            _selectedEdibility.contains(mushroom.edibility);
            
        final matchesFamily = _selectedFamilies.isEmpty || 
            _selectedFamilies.contains(mushroom.family);

        return matchesSearch && matchesEdibility && matchesFamily;
      }).toList();
    });
  }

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
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Pobierz unikalne rodziny do filtra
    final allFamilies = _mushrooms.map((m) => m.family).toSet().toList()..sort();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isSelectionMode ? 'Wybierz grzyba' : 'Atlas Grzybów'),
        actions: [
          Builder(
            builder: (context) => IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () => Scaffold.of(context).openEndDrawer(),
            ),
          ),
        ],
      ),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Color(0xFF2E7D32)),
              child: Text('Filtry', style: TextStyle(color: Colors.white, fontSize: 24)),
            ),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Jadalność', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            ...MushroomEdibility.values.map((edibility) {
              return CheckboxListTile(
                title: Row(
                  children: [
                    Icon(_getEdibilityIcon(edibility), color: _getEdibilityColor(edibility)),
                    const SizedBox(width: 8),
                    Text(_getEdibilityLabel(edibility)),
                  ],
                ),
                value: _selectedEdibility.contains(edibility),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _selectedEdibility.add(edibility);
                    } else {
                      _selectedEdibility.remove(edibility);
                    }
                    _filterMushrooms();
                  });
                },
              );
            }),
            const Divider(),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text('Kategorie', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            ...allFamilies.map((family) {
              return CheckboxListTile(
                title: Text(family),
                value: _selectedFamilies.contains(family),
                onChanged: (bool? value) {
                  setState(() {
                    if (value == true) {
                      _selectedFamilies.add(family);
                    } else {
                      _selectedFamilies.remove(family);
                    }
                    _filterMushrooms();
                  });
                },
              );
            }),
          ],
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: _searchController,
              decoration: const InputDecoration(
                labelText: 'Szukaj grzyba (nazwa, cechy)',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _filteredMushrooms.length,
              itemBuilder: (context, index) {
                final mushroom = _filteredMushrooms[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  child: ListTile(
                    leading: Stack(
                      children: [
                        FutureBuilder<File?>(
                          future: ImageService().getOrDownloadImage(mushroom.id, mushroom.imageUrl),
                          builder: (context, snapshot) {
                            if (snapshot.hasData && snapshot.data != null) {
                              return Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  image: DecorationImage(
                                    image: FileImage(snapshot.data!),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              );
                            } else {
                              return Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.image, color: Colors.grey, size: 20),
                              );
                            }
                          },
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 1),
                            ),
                            child: Icon(
                              _getEdibilityIcon(mushroom.edibility),
                              color: _getEdibilityColor(mushroom.edibility),
                              size: 16,
                            ),
                          ),
                        ),
                      ],
                    ),
                    title: Text(mushroom.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(mushroom.family, style: TextStyle(color: Colors.grey[600], fontStyle: FontStyle.italic)),
                        Text(mushroom.characteristics.take(2).join(', '), maxLines: 1, overflow: TextOverflow.ellipsis),
                      ],
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      if (widget.isSelectionMode) {
                        Navigator.pop(context, mushroom.name);
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MushroomDetailScreen(mushroom: mushroom),
                          ),
                        );
                      }
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
