import 'package:material_ui/material_ui.dart';
import '../models/suggestion.dart';

class SuggestionScreen extends StatefulWidget {
  const SuggestionScreen({super.key});

  @override
  State<SuggestionScreen> createState() => _SuggestionScreenState();
}

class _SuggestionScreenState extends State<SuggestionScreen> {
  final _nameController = TextEditingController();
  final _commentController = TextEditingController();
  final List<String> _types = ['Site historique', 'Plage', 'Nature', 'Ville'];
  String _type = 'Site historique';
  bool _visited = false;
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    _commentController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_nameController.text.trim().isEmpty) {
      setState(() => _error = 'Le nom du lieu est obligatoire');
      return;
    }
    final suggestion = Suggestion(
      name: _nameController.text.trim(),
      type: _type,
      visited: _visited,
      comment: _commentController.text.trim(),
    );
    Navigator.pop(context, suggestion);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Suggérer un lieu')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _nameController,
              decoration: InputDecoration(
                labelText: 'Nom du lieu',
                border: const OutlineInputBorder(),
                errorText: _error,
              ),
              onChanged: (_) {
                if (_error != null) setState(() => _error = null);
              },
            ),
            const SizedBox(height: 16),
            Text('Type de lieu',
                style: Theme.of(context).textTheme.titleMedium),
            RadioGroup<String>(
              groupValue: _type,
              onChanged: (value) {
                if (value != null) setState(() => _type = value);
              },
              child: Column(
                children: _types
                    .map((t) => RadioListTile<String>(
                          title: Text(t),
                          value: t,
                        ))
                    .toList(),
              ),
            ),
            CheckboxListTile(
              title: const Text('J\'ai déjà visité ce lieu'),
              value: _visited,
              onChanged: (value) => setState(() => _visited = value ?? false),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: _commentController,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Commentaire (optionnel)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Annuler'),
                ),
                const SizedBox(width: 8),
                ElevatedButton(
                  onPressed: _submit,
                  child: const Text('Envoyer'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}