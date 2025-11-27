class Country {
  final String name;
  final String capital;
  final String population;
  final String area;
  final String language;
  final String flagAsset;

  Country({
    required this.name,
    required this.capital,
    required this.population,
    required this.area,
    required this.language,
    required this.flagAsset,
  });

  factory Country.fromJson(Map<String, dynamic> json) {
    return Country(
      name: json['name'] as String,
      capital: json['capital'] as String,
      population: json['population'].toString(),
      area: json['area'].toString(),
      language: json['language'] as String,
      flagAsset: json['flagAsset'] as String,
    );
  }
}
