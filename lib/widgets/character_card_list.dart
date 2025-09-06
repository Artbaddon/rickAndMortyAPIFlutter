import 'package:flutter/material.dart';

import '../models/character.dart';
import 'character_card.dart';

class CharacterCardList extends StatelessWidget {
  final List<Character> characters;
  final Function(Character) onCardTap;
  final bool isLoading;
  final VoidCallback? onLoadMore;

  const CharacterCardList({
    super.key,
    required this.characters,
    required this.onCardTap,
    this.isLoading = false,
    this.onLoadMore,
  }); 
  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollNotification>(
      onNotification: (ScrollNotification scrollInfo) {
        if (!isLoading &&
            scrollInfo.metrics.pixels == scrollInfo.metrics.maxScrollExtent &&
            onLoadMore != null) {
          onLoadMore!();
          return true;
        }
        return false;
      },
      child: Column(
        children: [
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
              ),
              padding: const EdgeInsets.all(6.0),
              itemCount: characters.length + (isLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if(index == characters.length) {
                  return const Center(child: LinearProgressIndicator());
                }
                final character = characters[index];
                return CharacterCard(
                  character: character,
                  onTap: () => onCardTap(character),
                );
              },
            ),
          ),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
        ],
      ),
      
      
    );
  }

 
}