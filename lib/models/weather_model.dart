class Weather {
  final double temp;
  final String description;
  final DateTime dateTime;
  final double tempMin;
  final double tempMax;

  Weather( {
    required this.temp,
    required this.description,
    required this.dateTime,
    required this.tempMin,
    required this.tempMax,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      temp: json['main']['temp'].toDouble(),
      description: json['weather'][0]['description'],
      dateTime: DateTime.fromMillisecondsSinceEpoch(json['dt'] * 1000),
      tempMin: (json['main']['temp_min'] as num).toDouble(),
      tempMax: (json['main']['temp_max'] as num).toDouble(),
    );
  }

  factory Weather.fake() {
    return Weather(
      temp: 0.0,
      description: '',
      dateTime: DateTime.now(),
      tempMin: 0.0,
      tempMax: 0.0,
    );
  }

}
