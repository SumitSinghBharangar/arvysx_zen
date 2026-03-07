class Ambience {
  final String id;
  final String title;
  final String tag;
  final int durationSec;
  final String imageAsset;
  final String audioAsset;
  final String description;
  final List<String> sensoryChips;

  Ambience({
    required this.id,
    required this.title,
    required this.tag,
    required this.durationSec,
    required this.imageAsset,
    required this.audioAsset,
    required this.description,
    required this.sensoryChips,
  });

  // Factory constructor to create an Ambience from JSON
  factory Ambience.fromJson(Map<String, dynamic> json) {
    return Ambience(
      id: json['id'],
      title: json['title'],
      tag: json['tag'],
      durationSec: json['durationSec'],
      imageAsset: json['imageAsset'],
      audioAsset: json['audioAsset'],
      description: json['description'],
      sensoryChips: List<String>.from(json['sensoryChips']),
    );
  }
}
