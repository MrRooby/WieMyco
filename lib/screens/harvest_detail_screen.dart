import 'dart:io';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/harvest.dart';
import 'add_harvest_screen.dart';

class HarvestDetailScreen extends StatefulWidget {
  final Harvest harvest;

  const HarvestDetailScreen({super.key, required this.harvest});

  @override
  State<HarvestDetailScreen> createState() => _HarvestDetailScreenState();
}

class _HarvestDetailScreenState extends State<HarvestDetailScreen> {
  late Harvest _harvest;

  @override
  void initState() {
    super.initState();
    _harvest = widget.harvest;
  }

  Future<void> _editHarvest() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddHarvestScreen(harvestToEdit: _harvest),
      ),
    );

    if (result == true) {
      // Refresh data if edited (we might need to reload from DB or pass back the new object)
      // For simplicity, let's just pop with true to refresh the list, 
      // but here we want to update the view.
      // Since we don't have a "getById" easily accessible or we want to avoid extra calls,
      // we can rely on the list screen reloading.
      // But to update THIS screen, we should probably pop.
      if (mounted) {
        Navigator.pop(context, true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_harvest.mushroomName),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: _editHarvest,
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_harvest.imagePaths.isNotEmpty)
              SizedBox(
                height: 300,
                child: PageView.builder(
                  itemCount: _harvest.imagePaths.length,
                  itemBuilder: (context, index) {
                    return Image.file(
                      File(_harvest.imagePaths[index]),
                      width: double.infinity,
                      height: 300,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        height: 300,
                        color: Colors.grey,
                        child: const Center(child: Icon(Icons.image_not_supported, size: 50)),
                      ),
                    );
                  },
                ),
              )
            else
              Container(
                height: 300,
                color: Colors.grey[300],
                child: const Center(child: Icon(Icons.local_florist, size: 80, color: Colors.brown)),
              ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildInfoRow(Icons.calendar_today, 'Data', DateFormat('yyyy-MM-dd HH:mm').format(_harvest.date)),
                  _buildInfoRow(Icons.location_on, 'Lokalizacja', '${_harvest.latitude.toStringAsFixed(5)}, ${_harvest.longitude.toStringAsFixed(5)}'),
                  const SizedBox(height: 16),
                  const Text('Opis:', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Text(
                    _harvest.description.isNotEmpty ? _harvest.description : 'Brak opisu',
                    style: const TextStyle(fontSize: 16),
                  ),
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
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, color: Colors.green),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}
