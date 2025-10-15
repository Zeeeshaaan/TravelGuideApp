import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  final List<Map<String, String>> destinations = [
    {'name': 'Paris', 'desc': 'City of Lights and Love'},
    {'name': 'Tokyo', 'desc': 'Blend of tradition and modern life'},
    {'name': 'New York', 'desc': 'The city that never sleeps'},
    {'name': 'Dubai', 'desc': 'Luxury and innovation'},
    {'name': 'Rome', 'desc': 'Home of ancient history'},
    {'name': 'London', 'desc': 'Cultural and business hub'},
    {'name': 'Sydney', 'desc': 'Harbour city with iconic Opera House'},
    {'name': 'Bangkok', 'desc': 'Vibrant street life and temples'},
    {'name': 'Istanbul', 'desc': 'Bridge between Europe and Asia'},
    {'name': 'Bali', 'desc': 'Tropical paradise island'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: destinations.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.location_on),
          title: Text(destinations[index]['name']!),
          subtitle: Text(destinations[index]['desc']!),
        );
      },
    );
  }
}
