import 'package:flutter/material.dart';

void main() {
  runApp(const ChofysPetsApp());
}

class ChofysPetsApp extends StatelessWidget {
  const ChofysPetsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Chofy\'s Pets',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5F7), // Un fondo gris muy claro
      ),
      home: const CatalogPage(),
    );
  }
}

class CatalogPage extends StatelessWidget {
  const CatalogPage({super.key});

  // Lista de datos para las 14 imágenes.
  // Cada elemento es un mapa que contiene:
  // 'img': La URL de GitHub.
  // 'title': El título del producto.
  // 'sub': El subtítulo descriptivo.
  // 'icon': El icono (puedes cambiarlo si quieres iconos distintos por producto).
  final List<Map<String, dynamic>> products = const [
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/exam3.png',
      'title': 'Premium Dog Food',
      'sub': 'Fórmula Adulto Senior',
      'icon': Icons.pets, // Icono de huella
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/exam2.png',
      'title': 'Cordero Negro Wet',
      'sub': 'Alimento Húmedo Premium',
      'icon': Icons.soup_kitchen, // Icono de tazón/comida
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/exam1.png',
      'title': 'Scalibor Collar',
      'sub': 'croquetas para perro',
      'icon': Icons.shield, // Icono de escudo
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/hisotiral5.jpg',
      'title': 'Croquetas Special',
      'sub': 'Nutrición Completa Dog',
      'icon': Icons.grain, // Icono de granos/croquetas
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/hisotrial2.webp',
      'title': 'Pedigree Nutrición',
      'sub': 'Croquetas para Cachorro',
      'icon': Icons.baby_changing_station, // Representación de cachorro
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/historial1.jpg',
      'title': 'Royal Canin Wet',
      'sub': 'Salud Digestiva',
      'icon': Icons.medical_services_outlined, // Icono médico
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/historial3.jpg',
      'title': 'Whiskas Gatitos',
      'sub': 'Alimento Seco Pollo',
      'icon': Icons.wb_sunny_outlined, // Un icono genérico
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/historial4.1.webp',
      'title': 'Felix Sensations',
      'sub': 'Salsas Favoritas Gato',
      'icon': Icons.restaurant_menu, // Icono de menú/comida
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/historial4.2.jpg',
      'title': 'Pro Plan Purina',
      'sub': 'Fórmula OptiStart',
      'icon': Icons.star_border, // Un icono de estrella diferente
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina1.2.png',
      'title': 'Shampoo Mascotas',
      'sub': 'Higiene y Brillo',
      'icon': Icons.clean_hands, // Icono de limpieza
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina1.3.png',
      'title': 'Juguete Interactivo',
      'sub': 'Pelota de Goma',
      'icon': Icons.sports_volleyball, // Icono de pelota
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina1.5.png',
      'title': 'Collar Ajustable',
      'sub': 'Paseo Seguro',
      'icon': Icons.linear_scale, // Icono de cadena/collar
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina1.png',
      'title': 'Pedigree',
      'sub': 'alimento humedo para Perro',
      'icon': Icons.flatware, // Icono de cepillo
    },
    {
      'img': 'https://raw.githubusercontent.com/sofia-granados/imagenes-para-flutter-6j-11-febrero-2026/refs/heads/main/pagina2.2.png',
      'title': 'Ganador',
      'sub': 'Croqueta para perro',
      'icon': Icons.flatware, // Icono de cubiertos/plato
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Chofy's Pets",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFA672F),
        elevation: 4, // Añade una pequeña sombra
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(12),
        // Configuración de la cuadrícula: 2 columnas
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.72, // Ajusta esto para cambiar la altura de las tarjetas
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: products.length, // Total de 14 elementos
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            elevation: 3,
            shadowColor: Colors.black26,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // 1. Imagen desde GitHub (ocupa el espacio de arriba)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Image.network(
                        product['img']!,
                        fit: BoxFit.contain, // Mantiene la proporción de la imagen
                        errorBuilder: (context, error, stackTrace) =>
                            const Icon(Icons.broken_image, size: 50),
                      ),
                    ),
                  ),
                ),
                
                // Espacio antes de los textos
                const SizedBox(height: 4),

                // 2. Título (Negrita, centrado)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    product['title']!,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1, // Evita que se corte en dos líneas si es largo
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                const SizedBox(height: 2),

                // 3. Subtítulo (Gris, centrado)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    product['sub']!,
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),

                // 4. Icono (Centrado abajo, color negro)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Icon(
                    product['icon'],
                    color: Colors.black87,
                    size: 22,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}