import 'package:flutter/material.dart';
import 'gender_screen.dart';
import 'age_screen.dart';
import 'university_screen.dart';
import 'weather_screen.dart';
import 'pokemon_screen.dart';
import 'wordpress_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<_ToolboxItem> items = [
      _ToolboxItem(
          title: "Predictor de Género",
          icon: Icons.person,
          screen: GenderScreen(),
          gradient: [Colors.purple, Colors.deepPurple]),
      _ToolboxItem(
          title: "Predictor de Edad",
          icon: Icons.cake,
          screen: AgeScreen(),
          gradient: [Colors.orange, Colors.deepOrange]),
      _ToolboxItem(
          title: "Universidades",
          icon: Icons.school,
          screen: UniversityScreen(),
          gradient: [Colors.blue, Colors.indigo]),
      _ToolboxItem(
          title: "Clima RD",
          icon: Icons.wb_sunny,
          screen: WeatherScreen(),
          gradient: [Colors.teal, Colors.cyan]),
      _ToolboxItem(
          title: "Pokémon",
          icon: Icons.flash_on,
          screen: PokemonScreen(),
          gradient: [Colors.red, Colors.orangeAccent]),
      _ToolboxItem(
          title: "Noticias WP",
          icon: Icons.article,
          screen: WordpressScreen(),
          gradient: [Colors.green, Colors.lightGreen]),
      _ToolboxItem(
          title: "Acerca de",
          icon: Icons.info,
          screen: AboutScreen(),
          gradient: [Colors.deepPurple, Colors.purpleAccent]),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Toolbox App"),
        backgroundColor: Colors.indigo,
        centerTitle: true,
        elevation: 6,
        shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(24))),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 20),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => item.screen),
                );
              },
              child: TweenAnimationBuilder<double>(
                duration: const Duration(milliseconds: 200),
                tween: Tween(begin: 1, end: 1),
                builder: (context, scale, child) {
                  return Transform.scale(
                    scale: scale,
                    child: child,
                  );
                },
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: item.gradient,
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                  child: Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [Colors.white70, Colors.white54],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                        ),
                        child: Icon(item.icon, size: 32, color: item.gradient[1]),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                  color: Colors.black38,
                                  offset: Offset(1, 1),
                                  blurRadius: 3),
                            ],
                          ),
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios,
                          color: Colors.white70, size: 22),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ToolboxItem {
  final String title;
  final IconData icon;
  final Widget screen;
  final List<Color> gradient;

  _ToolboxItem(
      {required this.title,
      required this.icon,
      required this.screen,
      required this.gradient});
}