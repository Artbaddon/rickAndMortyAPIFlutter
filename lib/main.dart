import 'package:flutter/material.dart';
import 'services/character_service.dart';
import 'models/character.dart';
import 'widgets/character_card_list.dart';
import 'widgets/app_drawer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rick And Morty Characters',
      theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.greenAccent),
          useMaterial3: true),
      home: const CharacterHomePage(),
    );
  }
}

class CharacterHomePage extends StatefulWidget {
  const CharacterHomePage({super.key});

  @override
  State<CharacterHomePage> createState() => _CharacterHomePageState();
}

class _CharacterHomePageState extends State<CharacterHomePage> {
  final CharacterService _characterService = CharacterService();
  final List<Character> _characters = [];
  bool _isLoading = false;
  final int _limit = 10;

  @override
  void initState() {
    super.initState();
    _fetchCharacters();
  }

  Future<void> _fetchCharacters() async {
    if (_isLoading) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final newCharacters =
          await _characterService.fetchCharacters(limit: _limit);
      setState(() {
        _characters.addAll(newCharacters);
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
      });
      _showErrorSnackbar(e.toString());
    }
  }

  void _showErrorSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Error: $message'), backgroundColor: Colors.red),
    );
  }

  void _onCardTap(Character character) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(character.name),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.network(character.imageUrl),
            const SizedBox(height: 8.0),
            Text('Status: ${character.status}'),
            Text('Species: ${character.species}'),
            Text('Episodes: ${character.episodes.join(', ')}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rick And Morty Characters'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      drawer: const AppDrawer(), // <-- Add this line
      body: _characters.isEmpty && _isLoading
          ? const Center(child: LinearProgressIndicator())
          : CharacterCardList(
              characters: _characters,
              onCardTap: _onCardTap,
              isLoading: _isLoading,
              onLoadMore: _fetchCharacters,
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _fetchCharacters,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
