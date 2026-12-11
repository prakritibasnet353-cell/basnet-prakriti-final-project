
import 'package:material_ui/material_ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
        centerTitle: true,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 75,
                backgroundImage: AssetImage('assets/profile.png'),
              ),
              const SizedBox(height: 20),

              const Text(
                'Basnet Prakriti',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              const Text(
                'Student ID: 2024891031',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 25),

              const Text(
                'Recipe Explorer',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(height: 10),

              const Text(
                'Recipe Explorer is a simple app that helps users '
                'discover food categories, search for recipes, '
                'view cooking instructions, and save their '
                'favourite meals.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 25),

              const Text(
                'Thank you for using Recipe Explorer!',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
