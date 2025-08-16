import 'package:flutter/material.dart';

import '../models/weather_model.dart';

class ToDaysWeatherWidget extends StatelessWidget {

  final List<Weather> hourlyWeather;
   const ToDaysWeatherWidget({
    super.key, required this.hourlyWeather,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Color(0xFF778da9),
      ),
      child: Column(
        children: [
          Align(
              alignment: Alignment.centerLeft,
              child: Text('TODAY\'S Weather', style: TextStyle( color: Colors.white, fontWeight: FontWeight.w600))),
          SizedBox(height: 20,),
           hourlyWeather.isEmpty
              ? const Center(
            child: Text(
              "No data available",
              style: TextStyle(color: Colors.white),
            ),
          ):
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: hourlyWeather.map((item) => Container(
                margin: EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  children: [
                    Text("${item.dateTime.hour}:00" , style: TextStyle(color: Colors.white),),
                    Text("${item.temp.toStringAsFixed(0)}°C" , style: TextStyle(color: Colors.white),)
                  ],
                ),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}