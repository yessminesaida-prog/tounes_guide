import 'package:flutter/material.dart';
import '../data/destinations.dart';
import '../widgets/destination_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tounes Guide')),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.8,
        ),
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final d = destinations[index];
          return DestinationCard(
            destination: d,
            onTap: () {
              // Temporaire : l'écran de détails vient après
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(d.name)),
              );
            },
          );
        },
      ),
    );
  }
}