import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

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
            child: ListView(
              padding: const EdgeInsets.all(10),
              children: [
                Card(
                  child: InkWell(
                    onTap: () => context.push('/detail/Delhi'),
                    child: Row(
                      children: [
                        Hero(
                          tag: 'Delhi',
                          child: Image.network(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmoLt0nNSiGf1MJN7ewUJJRsQtVi67M_5s4w&s',
                            width: 100,
                            height: 100,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Column(
                          children: [
                            Text(
                              'Delhi',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('India'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: InkWell(
                    onTap: () => context.push('/detail/London'),
                    child: Row(
                      children: [
                        Hero(
                          tag: 'London',
                          child: Image.network(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ7oXQzJu5pj1hryh8b3nzD0Sst4R7153Cm8Q&s',
                            width: 100,
                            height: 100,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Column(
                          children: [
                            Text(
                              'London',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Britain'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: InkWell(
                    onTap: () => context.push('/detail/Vancouver'),
                    child: Row(
                      children: [
                        Hero(
                          tag: 'Vancouver',
                          child: Image.network(
                            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQiWL3Qcr8wzqFUplxOJG3dsLZE0G3hH5C0Fg&s',
                            width: 100,
                            height: 100,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Column(
                          children: [
                            Text(
                              'Vancouver',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('Canada'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Card(
                  child: InkWell(
                    onTap: () => context.push('/detail/NewYork'),
                    child: Row(
                      children: [
                        Hero(
                          tag: 'NewYork',
                          child: Image.network(
                            'https://cdn.britannica.com/61/93061-050-99147DCE/Statue-of-Liberty-Island-New-York-Bay.jpg',
                            width: 100,
                            height: 100,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Column(
                          children: [
                            Text(
                              'New York',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            Text('USA'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
