import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/harvest.dart';
import '../models/mushroom.dart';
import '../models/mushroom_data.dart';
import '../services/database_service.dart';
import 'harvest_detail_screen.dart';
import 'add_harvest_screen.dart';

enum SortOption { dateDesc, dateAsc, nameAsc, nameDesc, familyAsc }

class HarvestListScreen extends StatefulWidget {
  const HarvestListScreen({super.key});

  @override
  State<HarvestListScreen> createState() => _HarvestListScreenState();
}

class _HarvestListScreenState extends State<HarvestListScreen> {
  List<Harvest> _harvests = [];
  bool _isLoading = true;
  SortOption _sortOption = SortOption.dateDesc;

  @override
  void initState() {
    super.initState();
    _loadHarvests();
  }

  Future<void> _loadHarvests() async {
    setState(() => _isLoading = true);
    final harvests = await DatabaseService.instance.readAllHarvests();
    setState(() {
      _harvests = harvests;
      _sortHarvests();
      _isLoading = false;
    });
  }

  String _getFamily(String mushroomName) {
    try {
      final mushroom = MushroomData.mushrooms.firstWhere(
        (m) => m.name == mushroomName,
      );
      return mushroom.family;
    } catch (e) {
      return 'Inne';
    }
  }

  void _sortHarvests() {
    switch (_sortOption) {
      case SortOption.dateDesc:
        _harvests.sort((a, b) => b.date.compareTo(a.date));
        break;
      case SortOption.dateAsc:
        _harvests.sort((a, b) => a.date.compareTo(b.date));
        break;
      case SortOption.nameAsc:
        _harvests.sort((a, b) => a.mushroomName.compareTo(b.mushroomName));
        break;
      case SortOption.nameDesc:
        _harvests.sort((a, b) => b.mushroomName.compareTo(a.mushroomName));
        break;
      case SortOption.familyAsc:
        _harvests.sort((a, b) {
          final familyA = _getFamily(a.mushroomName);
          final familyB = _getFamily(b.mushroomName);
          int cmp = familyA.compareTo(familyB);
          if (cmp == 0) {
            return a.mushroomName.compareTo(b.mushroomName);
          }
          return cmp;
        });
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Moje Zbiory'),
        backgroundColor: Colors.green,
        actions: [
          PopupMenuButton<SortOption>(
            icon: const Icon(Icons.sort),
            onSelected: (SortOption result) {
              setState(() {
                _sortOption = result;
                _sortHarvests();
              });
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<SortOption>>[
              const PopupMenuItem<SortOption>(
                value: SortOption.dateDesc,
                child: Text('Data: od najnowszych'),
              ),
              const PopupMenuItem<SortOption>(
                value: SortOption.dateAsc,
                child: Text('Data: od najstarszych'),
              ),
              const PopupMenuItem<SortOption>(
                value: SortOption.nameAsc,
                child: Text('Nazwa: A-Z'),
              ),
              const PopupMenuItem<SortOption>(
                value: SortOption.nameDesc,
                child: Text('Nazwa: Z-A'),
              ),
              const PopupMenuItem<SortOption>(
                value: SortOption.familyAsc,
                child: Text('Rodzina'),
              ),
            ],
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _harvests.isEmpty
              ? const Center(
                  child: Text(
                    'Brak zapisanych zbiorów.\nDodaj coś na mapie!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16),
                  ),
                )
              : ListView.builder(
                  itemCount: _harvests.length,
                  itemBuilder: (context, index) {
                    final harvest = _harvests[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      child: ListTile(
                        leading: harvest.imagePath.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(8.0),
                                child: Image.file(
                                  File(harvest.imagePath),
                                  width: 50,
                                  height: 50,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      const Icon(Icons.image_not_supported),
                                ),
                              )
                            : const Icon(Icons.local_florist, size: 40, color: Colors.brown),
                        title: Text(
                          harvest.mushroomName,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (_sortOption == SortOption.familyAsc)
                              Text(
                                _getFamily(harvest.mushroomName),
                                style: TextStyle(color: Colors.green[700], fontStyle: FontStyle.italic, fontSize: 12),
                              ),
                            if (harvest.description.isNotEmpty)
                              Text(
                                harvest.description,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            Text(
                              DateFormat('yyyy-MM-dd HH:mm').format(harvest.date),
                              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                            ),
                          ],
                        ),
                        isThreeLine: true,
                        onTap: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => HarvestDetailScreen(harvest: harvest),
                            ),
                          );
                          _loadHarvests(); // Refresh list after returning
                        },
                        trailing: IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () async {
                            showDialog(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Usuń zbiór'),
                                content: const Text('Czy na pewno chcesz usunąć to znalezisko?'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.pop(ctx),
                                    child: const Text('Anuluj'),
                                  ),
                                  TextButton(
                                    onPressed: () async {
                                      Navigator.pop(ctx);
                                      if (harvest.id != null) {
                                        await DatabaseService.instance.delete(harvest.id!);
                                        _loadHarvests();
                                      }
                                    },
                                    child: const Text('Usuń', style: TextStyle(color: Colors.red)),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AddHarvestScreen(),
            ),
          );
          _loadHarvests();
        },
        backgroundColor: Colors.green,
        child: const Icon(Icons.add),
      ),
    );
  }
}
