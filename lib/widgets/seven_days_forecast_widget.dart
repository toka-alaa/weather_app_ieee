import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/weather_model.dart';

class WeekWeatherWidget extends StatelessWidget {
  final List<Weather> dailyWeather;

  const WeekWeatherWidget({
    super.key,
    required this.dailyWeather,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      height: 340,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF778da9),
      ),
      child: Column(
        children: [
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'WEEK\'S Weather',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: dailyWeather.isEmpty
                ? const Center(
              child: Text(
                "No data available",
                style: TextStyle(color: Colors.white),
              ),
            )
                : ListView.builder(
              physics: const NeverScrollableScrollPhysics(),
              itemCount: dailyWeather.length,
              itemBuilder: (context, index) {
                final item = dailyWeather[index];

                final dayName = item.dateTime.day == DateTime.now().day
                    ? "Today"
                    : DateFormat('EEEE').format(item.dateTime.toLocal());

                return SizedBox(
                  height: 60,
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            dayName,
                            style: const TextStyle(color: Colors.white),
                          ),
                          Text(
                            item.description,
                            style: const TextStyle(color: Colors.white),
                          ),

                          Text(
                            "${item.temp.toStringAsFixed(0)}°C",
                            style: const TextStyle(color: Colors.white),
                          ),
                        ],
                      ),
                      if (index != dailyWeather.length - 1)
                        const Divider(
                          thickness: 1,
                          color: Colors.white54,
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

