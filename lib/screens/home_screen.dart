import 'package:flutter/material.dart';
import 'package:actividad4/core/routes.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Map<String, String>> cities = [
      {
        'name': 'Delhi',
        'country': 'India',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmoLt0nNSiGf1MJN7ewUJJRsQtVi67M_5s4w&s',
        'tag': 'Delhi',
      },
      {
        'name': 'London',
        'country': 'Britain',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7oXQzJu5pj1hryh8b3nzD0Sst4R7153Cm8Q&s',
        'tag': 'London',
      },
      {
        'name': 'Vancouver',
        'country': 'Canada',
        'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQiWL3Qcr8wzqFUplxOJG3dsLZE0G3hH5C0Fg&s',
        'tag': 'Vancouver',
      },
      {
        'name': 'New York',
        'country': 'USA',
        'image': 'https://cdn.britannica.com/61/93061-050-99147DCE/Statue-of-Liberty-Island-New-York-Bay.jpg',
        'tag': 'NewYork',
      },
    ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Screen'),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(15),
            color: Colors.orangeAccent,
            child: const Text(
              '¡Hola usuario!',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(10),
              itemCount: cities.length,
              itemBuilder: (context, index) {
                final city = cities[index];
                return Card(
                  child: InkWell(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        Routes.detail,
                        arguments: city['tag'],
                      );
                    },
                    child: Row(
                      children: [
                        Hero(
                          tag: city['tag']!,
                          child: Image.network(
                            city['image']!,
                            width: 100,
                            height: 100,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              city['name']!,
                              style: const TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text(city['country']!),
                          ],
                        ),
                        const Spacer(),
                        IconButton(
                            onPressed: () {
                              showDialog<String>(context: context, builder:(BuildContext context) => AlertDialog(
                                title: const Text('Are you sure?'),
                                actions: [
                                  TextButton(onPressed: () {setState(() {}); Navigator.pop(context);}, child: const Text('No')),
                                  TextButton(onPressed: () {
                                    setState(() {
                                      cities.removeAt(index);
                                    });
                                    Navigator.pop(context);
                                  }, child: const Text('Yes')),
                                ],
                              ),);
                            },
                            icon: const Icon(Icons.remove_circle, color: Colors.red)),
                      ],
                    ),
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
