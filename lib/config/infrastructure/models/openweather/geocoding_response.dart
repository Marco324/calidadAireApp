class GeoCodingResponse {
    String name;
    double lat;
    double lon;
    String country;
    String state;

    GeoCodingResponse({
        required this.name,
        required this.lat,
        required this.lon,
        required this.country,
        required this.state,
    });

    factory GeoCodingResponse.fromJson(Map<String, dynamic> json) => GeoCodingResponse(
        name: json["name"],
        lat: json["lat"]?.toDouble(),
        lon: json["lon"]?.toDouble(),
        country: json["country"],
        state: json["state"] ?? 'No identificado',
    );

    Map<String, dynamic> toJson() => {
        "name": name,
        "lat": lat,
        "lon": lon,
        "country": country,
        "state": state,
    };
}

