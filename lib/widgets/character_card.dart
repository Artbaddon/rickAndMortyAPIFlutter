import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../models/character.dart';

class CharacterCard extends StatelessWidget {
  final Character character;
  final VoidCallback onTap;

  const CharacterCard(
      {super.key, required this.character, required this.onTap});
  Color _getStatusColor(String status) {
    final colors = {
      'Alive': Colors.green[400],
      'Dead': Colors.red[400],
      'Unknown': Colors.blueGrey,
    };

    return colors[status] ?? Colors.grey[400]!;
  }

  @override
  Widget build(BuildContext context) {
    return Card(
        elevation: 5,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.greenAccent, width: 2), // Added border color
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      character.formattedId,
                      style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Colors.black),
                    ),
                    Expanded(
                      child: Text(
                        character.capitalizedName,
                        textAlign: TextAlign.end,
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: Colors.black),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Center(
                  child: CachedNetworkImage(
                    imageUrl: character.imageUrl,
                    height: 100,
                    width: 100,
                    placeholder: (context, url) =>
                        const LinearProgressIndicator(),
                    errorWidget:
                        (context, url, errorPropertyTextConfiguration) =>
                            const Icon(Icons.error_outline),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Chip(
                      label: Text(
                        character.status,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      backgroundColor: _getStatusColor(character.status),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      character.species,
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildEpisodeInfo(
                        'Total Episodes', character.episodes.length.toString()),
                  ],
                ),
              ],
            ),
          ),
        ));
  }

  Widget _buildEpisodeInfo(String title, String count) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 10, color: Colors.black54),
        ),
        Text(
          count,
          style: const TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
