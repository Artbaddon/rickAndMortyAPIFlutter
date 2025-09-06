class Character {
  final int id;
  final String name;
  final String status;
  final String species;
  final String imageUrl;
  final List<String> episodes;

  Character(
      {required this.id,
      required this.name,
      required this.status,
      required this.species,
      required this.imageUrl,
      required this.episodes});

  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      id: json['id'],
      name: json['name'],
      status: json['status'],
      species: json['species'],
      imageUrl: json['image'],
      episodes: (json['episode'] as List)
          .map((episodeUrl) => (episodeUrl as String).split('/').last)
          .toList(),
    );
  }

  String get capitalizedName => name[0].toUpperCase() + name.substring(1);

  String get formattedId => '#${id.toString().padLeft(3, '0')}';
}
