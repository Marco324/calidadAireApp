class AirPollutionResponse {
  int aqi;
  Map<String, double> components;
  int dt;

  AirPollutionResponse({
    required this.aqi,
    required this.components,
    required this.dt,
  });

  factory AirPollutionResponse.fromJson(Map<String, dynamic> json) {
    final first = json["list"][0];
    return AirPollutionResponse(
      aqi: first["main"]["aqi"],
      components: Map.from(first["components"])
          .map((k, v) => MapEntry<String, double>(k, v?.toDouble())),
      dt: first["dt"],
    );
  }

  Map<String, dynamic> toJson() => {
        "list": [
          {
            "main": {"aqi": aqi},
            "components": Map.from(components)
                .map((k, v) => MapEntry<String, dynamic>(k, v)),
            "dt": dt,
          }
        ],
      };
}
