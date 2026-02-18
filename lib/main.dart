import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Soriana App',
      theme: ThemeData(
        // Paleta de colores amarillos y naranjas bajitos
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 245, 188, 45)),
        scaffoldBackgroundColor: const Color(0xFFFFFDE7), // Amarillo muy claro
        useMaterial3: true,
      ),
      home: const LacteosPage(),
    );
  }
}

class LacteosPage extends StatelessWidget {
  const LacteosPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Lista de productos de ejemplo
    final List<Map<String, String>> productos = [
      {
        'nombre': 'Leche Entera',
        'precio': '\$28.50',
        'imagen': 'https://raw.githubusercontent.com/Antonio347Vania/im-genes-para-flutter-6toI-11-Feb-2026/refs/heads/main/leche.jpg'
      },
      {
        'nombre': 'Yogurt Griego',
        'precio': '\$45.00',
        'imagen': 'https://raw.githubusercontent.com/Antonio347Vania/im-genes-para-flutter-6toI-11-Feb-2026/refs/heads/main/450f4dc95915b5c09d724dadb1ab284c.jpg'
      },
      {
        'nombre': 'Queso Crema',
        'precio': '\$32.00',
        'imagen': 'https://raw.githubusercontent.com/Antonio347Vania/im-genes-para-flutter-6toI-11-Feb-2026/refs/heads/main/queso%20crema.jpg'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7C02F), // Naranja bajito
        elevation: 0,
        // Logo en la parte superior izquierda
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.network(
            'https://raw.githubusercontent.com/Antonio347Vania/im-genes-para-flutter-6toI-11-Feb-2026/refs/heads/main/logo.jpg',
            fit: BoxFit.contain,
          ),
        ),
        // Título al centro
        title: const Text(
          'SORIANA',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        // Menú de hamburguesa a la derecha
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, color: Colors.black87),
            onPressed: () {
              // Acción del menú
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Lácteos',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.orange),
          ),
          const SizedBox(height: 16),
          // Grid para mostrar 2 productos por fila
          GridView.builder(
            shrinkWrap: true, 
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2, 
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9, // Ajustado para que el recuadro sea más cuadrado
            ),
            itemCount: productos.length,
            itemBuilder: (context, index) {
              return Card(
                color: Colors.white,
                elevation: 1,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                child: Column(
                  children: [
                    // Imagen ajustada con Padding para que no se vea gigante
                    Expanded(
                      flex: 3,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Image.network(
                          productos[index]['imagen']!,
                          fit: BoxFit.contain, // La imagen se ajusta sin recortarse
                        ),
                      ),
                    ),
                    // Información del producto
                    Expanded(
                      flex: 2,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            productos[index]['nombre']!,
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 4),
                          Text(
                            productos[index]['precio']!,
                            style: const TextStyle(
                              color: Colors.green, 
                              fontSize: 15, 
                              fontWeight: FontWeight.bold
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}