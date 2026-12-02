import '../models/destination.dart';

final List<Destination> destinations = [
  Destination(
    id: '1',
    name: 'Sidi Bou Saïd',
    region: 'Tunis',
    description: 'Village blanc et bleu qui domine la mer Méditerranée.',
    imagePath: 'assets/images/sidi_bou_said.png',
    latitude: 36.8702,
    longitude: 10.3417,
  ),
  Destination(
    id: '2',
    name: 'Amphithéâtre d\'El Jem',
    region: 'Mahdia',
    description: 'L\'un des plus grands amphithéâtres romains du monde.',
    imagePath: 'assets/images/el_jem.png',
    latitude: 35.2964,
    longitude: 10.7068,
  ),
  Destination(
    id: '3',
    name: 'Sousse',
    region: 'Sousse',
    description: 'Ville côtière avec une médina classée à l\'UNESCO.',
    imagePath: 'assets/images/sousse.png',
    latitude: 35.8256,
    longitude: 10.6369,
  ),
];