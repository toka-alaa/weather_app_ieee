/// YApi QuickType插件生成，具体参考文档:https://plugins.jetbrains.com/plugin/18847-yapi-quicktype/documentation

import 'dart:convert';

Weather weatherFromJson(String str) => Weather.fromJson(json.decode(str));

String weatherToJson(Weather data) => json.encode(data.toJson());

class Weather {
    Weather({
        required this.city,
        required this.cnt,
        required this.cod,
        required this.message,
        required this.list,
    });

    City city;
    int cnt;
    String cod;
    int message;
    List<ListElement> list;

    factory Weather.fromJson(Map<dynamic, dynamic> json) => Weather(
        city: City.fromJson(json["city"]),
        cnt: json["cnt"],
        cod: json["cod"],
        message: json["message"],
        list: List<ListElement>.from(json["list"].map((x) => ListElement.fromJson(x))),
    );

    Map<dynamic, dynamic> toJson() => {
        "city": city.toJson(),
        "cnt": cnt,
        "cod": cod,
        "message": message,
        "list": List<dynamic>.from(list.map((x) => x.toJson())),
    };
}

class City {
    City({
        required this.country,
        required this.coord,
        required this.sunrise,
        required this.timezone,
        required this.sunset,
        required this.name,
        required this.id,
        required this.population,
    });

    String country;
    Coord coord;
    int sunrise;
    int timezone;
    int sunset;
    String name;
    int id;
    int population;

    factory City.fromJson(Map<dynamic, dynamic> json) => City(
        country: json["country"],
        coord: Coord.fromJson(json["coord"]),
        sunrise: json["sunrise"],
        timezone: json["timezone"],
        sunset: json["sunset"],
        name: json["name"],
        id: json["id"],
        population: json["population"],
    );

    Map<dynamic, dynamic> toJson() => {
        "country": country,
        "coord": coord.toJson(),
        "sunrise": sunrise,
        "timezone": timezone,
        "sunset": sunset,
        "name": name,
        "id": id,
        "population": population,
    };
}

class Coord {
    Coord({
        required this.lon,
        required this.lat,
    });

    double lon;
    double lat;

    factory Coord.fromJson(Map<dynamic, dynamic> json) => Coord(
        lon: json["lon"]?.toDouble(),
        lat: json["lat"]?.toDouble(),
    );

    Map<dynamic, dynamic> toJson() => {
        "lon": lon,
        "lat": lat,
    };
}

class ListElement {
    ListElement({
        required this.dt,
        required this.pop,
        required this.visibility,
        required this.dtTxt,
        required this.weather,
        required this.main,
        required this.clouds,
        required this.sys,
        required this.wind,
    });

    int dt;
    int pop;
    int visibility;
    DateTime dtTxt;
    List<WeatherElement> weather;
    MainClass main;
    Clouds clouds;
    Sys sys;
    Wind wind;

    factory ListElement.fromJson(Map<dynamic, dynamic> json) => ListElement(
        dt: json["dt"],
        pop: json["pop"],
        visibility: json["visibility"],
        dtTxt: DateTime.parse(json["dt_txt"]),
        weather: List<WeatherElement>.from(json["weather"].map((x) => WeatherElement.fromJson(x))),
        main: MainClass.fromJson(json["main"]),
        clouds: Clouds.fromJson(json["clouds"]),
        sys: Sys.fromJson(json["sys"]),
        wind: Wind.fromJson(json["wind"]),
    );

    Map<dynamic, dynamic> toJson() => {
        "dt": dt,
        "pop": pop,
        "visibility": visibility,
        "dt_txt": dtTxt.toIso8601String(),
        "weather": List<dynamic>.from(weather.map((x) => x.toJson())),
        "main": main.toJson(),
        "clouds": clouds.toJson(),
        "sys": sys.toJson(),
        "wind": wind.toJson(),
    };
}

class Clouds {
    Clouds({
        required this.all,
    });

    int all;

    factory Clouds.fromJson(Map<dynamic, dynamic> json) => Clouds(
        all: json["all"],
    );

    Map<dynamic, dynamic> toJson() => {
        "all": all,
    };
}

class MainClass {
    MainClass({
        required this.temp,
        required this.tempMin,
        required this.grndLevel,
        required this.tempKf,
        required this.humidity,
        required this.pressure,
        required this.seaLevel,
        required this.feelsLike,
        required this.tempMax,
    });

    double temp;
    double tempMin;
    int grndLevel;
    double tempKf;
    int humidity;
    int pressure;
    int seaLevel;
    double feelsLike;
    double tempMax;

    factory MainClass.fromJson(Map<dynamic, dynamic> json) => MainClass(
        temp: json["temp"]?.toDouble(),
        tempMin: json["temp_min"]?.toDouble(),
        grndLevel: json["grnd_level"],
        tempKf: json["temp_kf"]?.toDouble(),
        humidity: json["humidity"],
        pressure: json["pressure"],
        seaLevel: json["sea_level"],
        feelsLike: json["feels_like"]?.toDouble(),
        tempMax: json["temp_max"]?.toDouble(),
    );

    Map<dynamic, dynamic> toJson() => {
        "temp": temp,
        "temp_min": tempMin,
        "grnd_level": grndLevel,
        "temp_kf": tempKf,
        "humidity": humidity,
        "pressure": pressure,
        "sea_level": seaLevel,
        "feels_like": feelsLike,
        "temp_max": tempMax,
    };
}

class Sys {
    Sys({
        required this.pod,
    });

    Pod pod;

    factory Sys.fromJson(Map<dynamic, dynamic> json) => Sys(
        pod: podValues.map[json["pod"]]!,
    );

    Map<dynamic, dynamic> toJson() => {
        "pod": podValues.reverse[pod],
    };
}

enum Pod { N, D }

final podValues = EnumValues({
    "d": Pod.D,
    "n": Pod.N
});

class WeatherElement {
    WeatherElement({
        required this.icon,
        required this.description,
        required this.main,
        required this.id,
    });

    String icon;
    Description description;
    MainEnum main;
    int id;

    factory WeatherElement.fromJson(Map<dynamic, dynamic> json) => WeatherElement(
        icon: json["icon"],
        description: descriptionValues.map[json["description"]]!,
        main: mainEnumValues.map[json["main"]]!,
        id: json["id"],
    );

    Map<dynamic, dynamic> toJson() => {
        "icon": icon,
        "description": descriptionValues.reverse[description],
        "main": mainEnumValues.reverse[main],
        "id": id,
    };
}

enum Description { SCATTERED_CLOUDS, FEW_CLOUDS, CLEAR_SKY, BROKEN_CLOUDS, OVERCAST_CLOUDS }

final descriptionValues = EnumValues({
    "broken clouds": Description.BROKEN_CLOUDS,
    "clear sky": Description.CLEAR_SKY,
    "few clouds": Description.FEW_CLOUDS,
    "overcast clouds": Description.OVERCAST_CLOUDS,
    "scattered clouds": Description.SCATTERED_CLOUDS
});

enum MainEnum { CLOUDS, CLEAR }

final mainEnumValues = EnumValues({
    "Clear": MainEnum.CLEAR,
    "Clouds": MainEnum.CLOUDS
});

class Wind {
    Wind({
        required this.deg,
        required this.speed,
        required this.gust,
    });

    int deg;
    double speed;
    double gust;

    factory Wind.fromJson(Map<dynamic, dynamic> json) => Wind(
        deg: json["deg"],
        speed: json["speed"]?.toDouble(),
        gust: json["gust"]?.toDouble(),
    );

    Map<dynamic, dynamic> toJson() => {
        "deg": deg,
        "speed": speed,
        "gust": gust,
    };
}

class EnumValues<T> {
    Map<String, T> map;
    late Map<T, String> reverseMap;

    EnumValues(this.map);

    Map<T, String> get reverse {
        reverseMap = map.map((k, v) => MapEntry(v, k));
        return reverseMap;
    }
}
