import '../models/destination.dart';

final List<Destination> destinations = [
  Destination(
    id: '1',
    name: 'Sidi Bou Saïd',
    region: 'Tunis',
    description: 'Village blanc et bleu qui domine la mer.',
    imagePath: 'assets/images/sidi_bou_said.png',
    latitude: 36.8702,
    longitude: 10.3417,
  ),
  Destination(
    id: '2',
    name: "Amphithéâtre d'El Jem",
    region: 'Mahdia',
    description: "L'un des plus grands amphithéâtres romains.",
    imagePath: 'assets/images/el_jem.png',
    latitude: 35.2964,
    longitude: 10.7068,
  ),
  Destination(
    id: '3',
    name: 'Sousse',
    region: 'Sousse',
    description: 'Ville côtière avec une médina classée.',
    imagePath: 'assets/images/sousse.png',
    latitude: 35.8256,
    longitude: 10.6369,
  ),
  Destination(
    id: '4',
    name: 'Djerba',
    region: 'Médenine',
    description: 'Île aux plages dorées, connue pour Houmt Souk et la synagogue de la Ghriba.',
    imagePath: 'assets/images/djerba.png',
    latitude: 33.8750,
    longitude: 10.8575,
  ),
  Destination(
    id: '5',
    name: 'Tozeur',
    region: 'Tozeur',
    description:
        'Oasis aux portes du Sahara, célèbre pour ses palmeraies et son architecture en briques.',
    imagePath: 'assets/images/tozeur.png',
    latitude: 33.9197,
    longitude: 8.1335,
  ),
  Destination(
    id: '6',
    name: 'Kairouan',
    region: 'Kairouan',
    description:
        'Ville sainte de l\'islam, connue pour sa Grande Mosquée et sa médina.',
    imagePath: 'assets/images/kairouan.png',
    latitude: 35.6781,
    longitude: 10.0963,
  ),
];
