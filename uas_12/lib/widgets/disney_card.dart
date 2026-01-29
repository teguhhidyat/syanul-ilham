import 'package:flutter/material.dart';
import '../models/disney_character.dart';
import '../pages/disney_detail_page.dart';

class DisneyCard extends StatelessWidget {
  final DisneyCharacter character;

  const DisneyCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),
      child: ListTile(
        leading: Image.network(
          character.imageUrl,
          width: 50,
          height: 50,
          fit: BoxFit.cover,
        ),
        title: Text(character.name),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  DisneyDetailPage(character: character),
            ),
          );
        },
      ),
    );
  }
}
