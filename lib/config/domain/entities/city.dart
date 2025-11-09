class City {
  final int? id;
  final String name;
  final double lat;
  final double lon;
  final String country;
  final String state;

  City({
    this.id,
    required this.name,
    required this.lat,
    required this.lon,
    required this.country,
    required this.state,
  });

  City copyWith({
    final int? id
  }) => City(id: id ?? this.id,name: name, lat: lat, lon: lon, country: country, state: state);
}
