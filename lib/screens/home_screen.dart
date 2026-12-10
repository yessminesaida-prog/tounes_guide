import 'package:material_ui/material_ui.dart';

import '../data/destinations.dart';
import '../models/suggestion.dart';
import '../widgets/destination_card.dart';
import 'details_screen.dart';
import 'favorites_screen.dart';
import 'suggestion_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Future<void> _openSuggestionForm() async {
    final result = await Navigator.push<Suggestion>(
      context,
      MaterialPageRoute(builder: (_) => const SuggestionScreen()),
    );
    if (result == null || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Merci ! "${result.name}" (${result.type}) a été suggéré.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tounes Guide'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
              if (!mounted) return;
              setState(() {});
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openSuggestionForm,
        icon: const Icon(Icons.add),
        label: const Text('Suggérer'),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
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
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailsScreen(destination: d),
                ),
              );
              if (!mounted) return;
              setState(() {});
            },
          );
        },
      ),
    );
  }
}
