import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../models/harvest.dart';

class UserProfileScreen extends StatefulWidget {
  const UserProfileScreen({super.key});

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  int _totalHarvests = 0;
  int _totalPhotos = 0;
  String _favoriteMushroom = 'Brak danych';
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    final harvests = await DatabaseService.instance.readAllHarvests();
    
    int photosCount = 0;
    Map<String, int> mushroomCounts = {};

    for (var harvest in harvests) {
      photosCount += harvest.imagePaths.length;
      mushroomCounts[harvest.mushroomName] = (mushroomCounts[harvest.mushroomName] ?? 0) + 1;
    }

    String fav = 'Brak danych';
    if (mushroomCounts.isNotEmpty) {
      var sortedEntries = mushroomCounts.entries.toList()
        ..sort((a, b) => b.value.compareTo(a.value));
      fav = sortedEntries.first.key;
    }

    if (mounted) {
      setState(() {
        _totalHarvests = harvests.length;
        _totalPhotos = photosCount;
        _favoriteMushroom = fav;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Grzybiarza'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF2E7D32), Color(0xFF4CAF50)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 30),
                  const CircleAvatar(
                    radius: 60,
                    backgroundColor: Color(0xFF8D6E63),
                    child: Icon(Icons.person, size: 80, color: Colors.white),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Twoje Statystyki',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: const Color(0xFF3E2723),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 30),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: _buildStatCard(
                            'Zbiory',
                            _totalHarvests.toString(),
                            Icons.shopping_basket,
                            Colors.orange,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildStatCard(
                            'Zdjęcia',
                            _totalPhotos.toString(),
                            Icons.photo_library,
                            Colors.blue,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: _buildStatCard(
                      'Ulubiony Grzyb',
                      _favoriteMushroom,
                      Icons.favorite,
                      Colors.red,
                      isFullWidth: true,
                    ),
                  ),
                  const SizedBox(height: 30),
                  // Placeholder for settings or other info
                  ListTile(
                    leading: const Icon(Icons.settings, color: Color(0xFF5D4037)),
                    title: const Text('Ustawienia'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Ustawienia wkrótce!')),
                      );
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.info, color: Color(0xFF5D4037)),
                    title: const Text('O aplikacji'),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      showAboutDialog(
                        context: context,
                        applicationName: 'WieMyco',
                        applicationVersion: '1.0.0',
                        applicationIcon: const Icon(Icons.local_florist, size: 50, color: Colors.green),
                        children: [
                          const Text('Aplikacja dla pasjonatów grzybobrania.'),
                        ],
                      );
                    },
                  ),
                ],
              ),
            ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color, {bool isFullWidth = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 8),
          Text(
            value,
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
              color: const Color(0xFF3E2723),
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
    );
  }
}
