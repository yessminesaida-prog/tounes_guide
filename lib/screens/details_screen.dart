import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/destination.dart';

class DetailsScreen extends StatefulWidget {
  final Destination destination;

  const DetailsScreen({super.key, required this.destination});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  void _toggleFavorite() {
    setState(() {
      widget.destination.isFavorite = !widget.destination.isFavorite;
    });
    final message = widget.destination.isFavorite
        ? 'Ajouté aux favoris'
        : 'Retiré des favoris';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), duration: const Duration(seconds: 1)),
    );
  }

  void _showInfo() {
    final d = widget.destination;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(d.name),
        content: Text(
          'Région : ${d.region}\nCoordonnées : ${d.latitude}, ${d.longitude}',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  Future<void> _openMap() async {
    final d = widget.destination;
    final uri = Uri.parse(
      'https://www.google.com/maps/search/?api=1&query=${d.latitude},${d.longitude}',
    );
    final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Impossible d\'ouvrir la carte')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.destination;
    return Scaffold(
      appBar: AppBar(
        title: Text(d.name),
        actions: [
          IconButton(
            onPressed: _toggleFavorite,
            icon: Icon(
              d.isFavorite ? Icons.favorite : Icons.favorite_border,
              color: d.isFavorite ? Colors.red : null,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onDoubleTap: _toggleFavorite,
              onLongPress: _showInfo,
              child: Stack(
                children: [
                  Image.asset(
                    d.imagePath,
                    width: double.infinity,
                    height: 260,
                    fit: BoxFit.cover,
                  ),
                  if (d.isFavorite)
                    const Positioned(
                      top: 12,
                      right: 12,
                      child: Icon(Icons.favorite, color: Colors.red, size: 32),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.name,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.place, size: 18),
                      const SizedBox(width: 4),
                      Text(d.region),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(d.description),
                  const SizedBox(height: 8),
                  const Text(
                    'Astuce : double appui sur l\'image pour ajouter aux favoris, appui long pour plus d\'infos.',
                    style: TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _openMap,
                      icon: const Icon(Icons.map),
                      label: const Text('Voir sur la carte'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
