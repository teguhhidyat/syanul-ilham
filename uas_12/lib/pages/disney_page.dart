import 'package:flutter/material.dart';
import '../models/disney_character.dart';
import '../services/disney_service.dart';
import '../widgets/disney_card.dart';

class DisneyPage extends StatefulWidget {
  const DisneyPage({super.key});

  @override
  State<DisneyPage> createState() => _DisneyPageState();
}

class _DisneyPageState extends State<DisneyPage> {
  final DisneyService service = DisneyService();

  List<DisneyCharacter> characters = [];
  bool isLoading = true;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    fetchCharacters();
  }

  Future<void> fetchCharacters() async {
    try {
      characters = await service.getCharacters();
    } catch (e) {
      errorMessage = 'Gagal memuat data';
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage.isNotEmpty) {
      return Scaffold(
        body: Center(child: Text(errorMessage)),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Disney Characters')),
      body: ListView.builder(
        itemCount: characters.length,
        itemBuilder: (context, index) {
          return DisneyCard(character: characters[index]);
        },
      ),
    );
  }
}
