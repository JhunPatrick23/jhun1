import 'package:flutter/material.dart';
import 'diary_page.dart';
import 'weather_page.dart';
import 'special_feature_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFD3E7DF),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 40, 224, 169),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Home',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 📘 Diary Button
              _buildFeatureCard(
                context,
                title: "Diary",
                icon: Icons.book,
                color: const Color.fromARGB(255, 40, 224, 169),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const DiaryPage()),
                  );
                },
              ),
              const SizedBox(height: 30),

              // ☁️ Weather Button
              _buildFeatureCard(
                context,
                title: "Weather",
                icon: Icons.cloud,
                color: const Color.fromARGB(255, 40, 224, 169),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const WeatherPage(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 30),

              // 🌟 Special Feature Button (Now Working)
              _buildFeatureCard(
                context,
                title: "Special Feature",
                icon: Icons.star,
                color: const Color.fromARGB(255, 40, 224, 169),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SpecialFeaturePage(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🟢 Feature Card Builder (exact pixel sizes)
  Widget _buildFeatureCard(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140, // exact pixel height
        width: 250, // exact pixel width
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 8,
              offset: Offset(3, 5),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 55, color: color),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
