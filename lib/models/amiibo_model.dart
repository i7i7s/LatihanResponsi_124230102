class Amiibo {
  final String head;
  final String tail;
  final String name;
  final String character;
  final String gameSeries;
  final String amiiboSeries;
  final String type;
  final String image;
  final ReleaseDate? release;

  Amiibo({
    required this.head,
    required this.tail,
    required this.name,
    required this.character,
    required this.gameSeries,
    required this.amiiboSeries,
    required this.type,
    required this.image,
    this.release,
  });

  factory Amiibo.fromJson(Map<String, dynamic> json) {
    return Amiibo(
      head: json['head'] ?? '',
      tail: json['tail'] ?? '',
      name: json['name'] ?? '',
      character: json['character'] ?? '',
      gameSeries: json['gameSeries'] ?? '',
      amiiboSeries: json['amiiboSeries'] ?? '',
      type: json['type'] ?? '',
      image: json['image'] ?? '',
      release: json['release'] != null ? ReleaseDate.fromJson(json['release']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'head': head,
      'tail': tail,
      'name': name,
      'character': character,
      'gameSeries': gameSeries,
      'amiiboSeries': amiiboSeries,
      'type': type,
      'image': image,
      'release': release?.toJson(),
    };
  }

  String get uniqueId => '$head$tail';
}

class ReleaseDate {
  final String? au;
  final String? eu;
  final String? jp;
  final String? na;

  ReleaseDate({this.au, this.eu, this.jp, this.na});

  factory ReleaseDate.fromJson(Map<String, dynamic> json) {
    return ReleaseDate(
      au: json['au'],
      eu: json['eu'],
      jp: json['jp'],
      na: json['na'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'au': au,
      'eu': eu,
      'jp': jp,
      'na': na,
    };
  }
}
