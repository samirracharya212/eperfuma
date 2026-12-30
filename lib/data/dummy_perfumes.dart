import 'package:eperfuma/models/perfume_model.dart';
import 'package:material_ui/material_ui.dart';

// Dummy data until the backend is connected.
const blu = PerfumeModel(
  name: 'Blu',
  price: 7200,
  image: 'assets/images/blu.jpg',
  bottleColor: Color(0xFF7FB2CC),
);
const sauvage = PerfumeModel(
  name: 'Sauvage',
  price: 24000,
  image: 'assets/images/sauvage.jpg',
  bottleColor: Color(0xFF2B3040),
);
const bleuDeChanel = PerfumeModel(
  name: 'Bleu de Chanel',
  price: 21400,
  image: 'assets/images/bleu_de_chanel.jpg',
  bottleColor: Color(0xFF141A2E),
);
const valentino = PerfumeModel(
  name: 'Valentino',
  price: 15700,
  image: 'assets/images/valentino.jpg',
  bottleColor: Color(0xFF4A1F24),
);
const versaceEros = PerfumeModel(
  name: 'Versace Eros',
  price: 6800,
  image: 'assets/images/versace_eros.jpg',
  bottleColor: Color(0xFF128585),
);
const nauticaVoyage = PerfumeModel(
  name: 'Nautica Voyage',
  price: 5500,
  image: 'assets/images/nautica_voyage.jpg',
  bottleColor: Color(0xFF68A9C4),
);

const allPerfumes = [
  blu,
  sauvage,
  bleuDeChanel,
  valentino,
  versaceEros,
  nauticaVoyage,
];
const bestsellers = [blu, valentino];
const morePerfumes = [sauvage, bleuDeChanel, versaceEros, nauticaVoyage];
const savedPerfumes = [nauticaVoyage];
