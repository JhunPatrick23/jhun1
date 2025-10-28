import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherPage extends StatefulWidget {
  const WeatherPage({super.key});

  @override
  State<WeatherPage> createState() => _WeatherPageState();
}

class _WeatherPageState extends State<WeatherPage> {
  final String apiKey =
      '3d6568f2350f4a381642a8fbf463d92e'; // 🔑 Replace with your API key
  String selectedMunicipality = 'Tarlac City';
  Map<String, dynamic>? weatherData;
  bool isLoading = false;

  final List<String> municipalities = [
    'Tarlac City',
    'Bamban',
    'Capas',
    'Concepcion',
    'Gerona',
    'La Paz',
    'Mayantoc',
    'Moncada',
    'Paniqui',
    'Pura',
    'Ramos',
    'San Clemente',
    'San Jose',
    'San Manuel',
    'Santa Ignacia',
    'Victoria',
  ];

  Future<void> fetchWeather() async {
    setState(() => isLoading = true);
    try {
      final url = Uri.parse(
        'https://api.openweathermap.org/data/2.5/weather?q=$selectedMunicipality,PH&appid=$apiKey&units=metric',
      );
      final response = await http.get(url);

      if (response.statusCode == 200) {
        setState(() {
          weatherData = json.decode(response.body);
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Error fetching weather data')));
      }
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to connect. Please check internet.')),
      );
    }
  }

  String getWeatherIcon(String main) {
    switch (main.toLowerCase()) {
      case 'clouds':
        return '☁️';
      case 'rain':
        return '🌧️';
      case 'thunderstorm':
        return '⛈️';
      case 'drizzle':
        return '🌦️';
      case 'clear':
        return '☀️';
      case 'wind':
        return '🌬️';
      default:
        return '🌡️';
    }
  }

  @override
  void initState() {
    super.initState();
    fetchWeather();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD3E7DF),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 40, 224, 169),
        title: const Text('Weather of Municipalities in Tarlac'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            DropdownButton<String>(
              value: selectedMunicipality,
              isExpanded: true,
              dropdownColor: Colors.white,
              style: const TextStyle(color: Colors.black, fontSize: 18),
              items: municipalities
                  .map((mun) => DropdownMenuItem(value: mun, child: Text(mun)))
                  .toList(),
              onChanged: (value) {
                setState(() => selectedMunicipality = value!);
                fetchWeather();
              },
            ),
            const SizedBox(height: 20),
            isLoading
                ? const CircularProgressIndicator()
                : weatherData == null
                ? const Text('No data available')
                : _buildWeatherCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherCard() {
    final weather = weatherData!['weather'][0];
    final main = weather['main'];
    final description = weather['description'];
    final temp = weatherData!['main']['temp'];
    final humidity = weatherData!['main']['humidity'];
    final windSpeed = weatherData!['wind']['speed'];
    final chanceOfRain = weatherData!['clouds']['all'];
    final isThunder = main.toLowerCase().contains('thunder');

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 5,
      child: Container(
        padding: const EdgeInsets.all(20),
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color.fromARGB(255, 40, 224, 169),
              Color.fromARGB(255, 20, 180, 130),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          children: [
            Text(
              selectedMunicipality,
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 10),
            Text(getWeatherIcon(main), style: const TextStyle(fontSize: 50)),
            Text(
              '${temp.toStringAsFixed(1)}°C',
              style: const TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            Text(
              '$description',
              style: const TextStyle(fontSize: 18, color: Colors.white),
            ),
            const SizedBox(height: 15),
            Text(
              '💧 Humidity: $humidity%',
              style: const TextStyle(color: Colors.white),
            ),
            Text(
              '🌬️ Wind: ${windSpeed.toStringAsFixed(1)} m/s',
              style: const TextStyle(color: Colors.white),
            ),
            Text(
              '☔ Rain Chance: $chanceOfRain%',
              style: const TextStyle(color: Colors.white),
            ),
            if (isThunder)
              const Text(
                '⚡ Thunderstorm Alert!',
                style: TextStyle(
                  color: Colors.yellowAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
