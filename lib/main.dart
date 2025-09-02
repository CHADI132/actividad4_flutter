import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // opcional, quita el banner de debug
      title: 'Pastelería Dulce Sabor',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Flutter layout demo'),
          centerTitle: true,
        ),
        body: ListView(
          children: [
            Image.asset(
              'assets/imagenes/2.Webp', // 👈 tu imagen
              width: 600,
              height: 240,
              fit: BoxFit.cover,
            ),
            titleSection,
            buttonSection,
            textSection,
          ],
        ),
      ),
    );
  }
}

// 🔹 Sección de título centrado
Widget titleSection = Container(
  padding: const EdgeInsets.all(32),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      const Text(
        'Pastelería Dulce Sabor',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 8),
      const Text(
        'Medellín, Colombia',
        style: TextStyle(
          color: Colors.grey,
        ),
        textAlign: TextAlign.center,
      ),
      const SizedBox(height: 8),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.star,
            color: Colors.red[500],
          ),
          const SizedBox(width: 4),
          const Text('120'),
        ],
      ),
    ],
  ),
);

// 🔹 Color para los botones
Color color = Colors.pink;

// 🔹 Sección de botones
Widget buttonSection = Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  children: [
    _buildButtonColumn(color, Icons.cake, 'PEDIDO'),
    _buildButtonColumn(color, Icons.location_on, 'UBICACIÓN'),
    _buildButtonColumn(color, Icons.phone, 'CONTACTO'),
  ],
);

Column _buildButtonColumn(Color color, IconData icon, String label) {
  return Column(
    mainAxisSize: MainAxisSize.min,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icon, color: color),
      Container(
        margin: const EdgeInsets.only(top: 8),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
            color: color,
          ),
        ),
      ),
    ],
  );
}

// 🔹 Texto descriptivo de la pastelería
Widget textSection = const Padding(
  padding: EdgeInsets.all(32),
  child: Text(
    'Nuestra pastelería es un espacio dedicado a endulzar los momentos más '
    'especiales de la vida. Elaboramos postres artesanales con ingredientes '
    'frescos y de la más alta calidad, cuidando cada detalle en sabor, textura '
    'y presentación. Ofrecemos una amplia variedad de productos que incluyen '
    'tortas personalizadas, cupcakes, galletas y postres fríos, siempre con un '
    'toque único que combina tradición y creatividad. '
    'Nuestro compromiso es brindar experiencias memorables a través de la repostería, '
    'haciendo que cada bocado sea un momento de felicidad.',
    softWrap: true,
    textAlign: TextAlign.justify, // 👈 para que se vea más ordenado
  ),
);
