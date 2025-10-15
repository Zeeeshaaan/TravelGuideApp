import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  final List<Map<String, String>> attractions = [
    {
      'image': 'assests/tajmahal.png',
      'title': 'Taj Mahal'
    },
    {
      'image': 'assests/eiffeltower.png',
      'title': 'Eiffel Tower'
    },
    {
      'image': 'assests/great_wall_of_china.png',
      'title': 'Great Wall of China'
    },
    {
      'image': 'assests/coloseum.png',
      'title': 'Colosseum'
    },
    {
      'image': 'assests/statue of liberty.png',
      'title': 'Statue of Liberty'
    },
    {
      'image': 'assests/machu pichu.png',
      'title': 'Machu Picchu'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(10),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 0.8,
      ),
      itemCount: attractions.length,
      itemBuilder: (context, index) {
        return Column(
          children: [
            Expanded(
              child: Image.network(attractions[index]['image']!, fit: BoxFit.cover),
            ),
            const SizedBox(height: 5),
            Text(
              attractions[index]['title']!,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        );
      },
    );
  }
}
