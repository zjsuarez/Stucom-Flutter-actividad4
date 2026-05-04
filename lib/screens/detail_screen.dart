import 'package:actividad4/core/routes.dart';
import 'package:flutter/material.dart';
import 'package:actividad4/screens/home_screen.dart';

class DetailScreen extends StatelessWidget {
  final String cityName;

  const DetailScreen({super.key, required this.cityName});

  @override
  Widget build(BuildContext context) {
    String description = '';
    String imageUrl = '';

    if (cityName == 'Delhi') {
      imageUrl =
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmoLt0nNSiGf1MJN7ewUJJRsQtVi67M_5s4w&s';
      description =
          'Capital de la India, es una enorme área metropolitana situada en el norte del país. La ciudad vieja de Delhi es un barrio que data del siglo XVII donde se encuentra el imponente Fuerte Rojo mogol, símbolo de la India.';
    } else if (cityName == 'London') {
      imageUrl =
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7oXQzJu5pj1hryh8b3nzD0Sst4R7153Cm8Q&s';
      description =
          'Londres, la capital de Inglaterra y del Reino Unido, es una ciudad del siglo XXI con una historia que se remonta a la época romana. En su centro se encuentran el imponente Palacio del Parlamento, la icónica torre del reloj "Big Ben" y la Abadía de Westminster.';
    } else if (cityName == 'Vancouver') {
      imageUrl =
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQiWL3Qcr8wzqFUplxOJG3dsLZE0G3hH5C0Fg&s';
      description =
          'Vancouver, un bullicioso puerto de la costa oeste de la Columbia Británica, se encuentra entre las ciudades más densas y con mayor diversidad étnica de Canadá. Es un lugar popular para filmar películas, rodeado de montañas y con una escena artística, teatral y musical vibrante.';
    } else if (cityName == 'NewYork') {
      imageUrl =
          'https://cdn.britannica.com/61/93061-050-99147DCE/Statue-of-Liberty-Island-New-York-Bay.jpg';
      description =
          'La ciudad de Nueva York comprende 5 distritos situados en el lugar donde el río Hudson desemboca en el océano Atlántico. En su centro se encuentra Manhattan, un distrito densamente poblado que se encuentra entre los principales centros comerciales, financieros y culturales del mundo.';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('City Detail'),
        backgroundColor: Colors.blue,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              color: Colors.orangeAccent,
              child: Text(
                cityName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: 20),

            Hero(
              tag: cityName,
              child: Image.network(
                imageUrl,
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () {
                showDialog<String>(
                  context: context,
                  builder: (BuildContext context) => AlertDialog(
                    title: const Text('Are you sure?'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('No'),
                      ),
                      TextButton(
                        onPressed: () {
                          cities.removeWhere((city) => city['tag'] == cityName);
                          Navigator.pop(context); 
                          Navigator.pushReplacementNamed(context, Routes.home);
                        },
                        child: const Text('Yes'),
                      ),
                    ],
                  ),
                );
              },
              icon: const Icon(Icons.delete, color: Colors.red),
              label: const Text('Remove City', style: TextStyle(color: Colors.red)),
            ),
            const SizedBox(height: 30),
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.green, width: 2),
              ),
              child: Text(
                description,
                style: const TextStyle(fontSize: 18),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
