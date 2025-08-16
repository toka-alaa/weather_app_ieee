import 'package:flutter/material.dart';
import '../api_services/weather_services.dart';
import '../models/weather_model.dart';
import '../widgets/seven_days_forecast_widget.dart';
import '../widgets/todays_widget.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {

  TextEditingController searchController = TextEditingController();
  final weatherService = WeatherService();

  String cityName = "";
  double currentTemp = 0;
  double chanceOfRain = 0;
  List<Weather> hourlyWeather = [];
  List<Weather> dailyWeather = [];

  void searchCity() async {
    final data = await weatherService.getWeather(searchController.text);
    setState(() {
      cityName = searchController.text;
      currentTemp = data[0].temp;
      hourlyWeather = data
          .where((item) => item.dateTime.toLocal().day == DateTime.now().day)
          .take(8)
          .toList();
      dailyWeather = data
          .where((item) => item.dateTime.toLocal().hour == 12)
          .take(7)
          .toList();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFe0e1dd),
      appBar: AppBar(
        surfaceTintColor: Color(0xFFe0e1dd),
        backgroundColor: Color(0xFFe0e1dd),
        title: Text('Weather App'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Column(
            children: [
              TextField(
                onSubmitted: (value) => searchCity(),
                controller: searchController,

                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Search for a city',
                ),
              ),
              SizedBox(height: 50),
              ToDaysWeatherWidget( hourlyWeather: hourlyWeather),
              SizedBox(height: 20),
              WeekWeatherWidget( dailyWeather: dailyWeather),
            ],
          ),
        ),
      ),
    );
  }
}