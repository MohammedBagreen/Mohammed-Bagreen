import 'package:flutter/material.dart';

void main() {
<<<<<<< HEAD
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Listing',
      home: ProductListScreen(),
      debugShowCheckedModeBanner: false,
=======
  runApp(const TasbeehApp());
}

class TasbeehApp extends StatelessWidget {
  const TasbeehApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مسبحة إلكترونية',
      debugShowCheckedModeBanner: false,
      home: const TasbeehPage(),
>>>>>>> 3a0b84f1862f644bf21a51b34de811fd0f592bea
    );
  }
}

<<<<<<< HEAD
class ProductListScreen extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      'name': 'iPhone',
      'description': 'iPhone is the stylist phone ever',
      'price': 1000,
      'color': Colors.purpleAccent,
    },
    {
      'name': 'Pixel',
      'description': 'Pixel is the most featureful phone ever',
      'price': 800,
      'color': Colors.blueAccent,
    },
    {
      'name': 'Laptop',
      'description': 'Laptop is most productive development tool',
      'price': 2000,
      'color': Colors.greenAccent[400],
    },
    {
      'name': 'Tablet',
      'description': 'Tablet is the most useful device ever for meeting',
      'price': 1500,
      'color': Colors.amberAccent[700],
    },
    {
      'name': 'Pendrive',
      'description': 'Pendrive is very useful storage device',
      'price': 100,
      'color': Colors.deepOrangeAccent,
    },
  ];
=======
class TasbeehPage extends StatefulWidget {
  const TasbeehPage({super.key});

  @override
  State<TasbeehPage> createState() => _TasbeehPageState();
}

class _TasbeehPageState extends State<TasbeehPage> {
  int subhan = 0;
  int hamd = 0;
  int akbar = 0;
>>>>>>> 3a0b84f1862f644bf21a51b34de811fd0f592bea

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
<<<<<<< HEAD
        title: const Text(
          'Product Listing',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: const EdgeInsets.all(8),
            elevation: 4,
            child: Row(
              children: [
                Container(
                  width: 100,
                  height: 100,
                  color: product['color'],
                  alignment: Alignment.center,
                  child: Text(
                    product['name'].toLowerCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product['name'],
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(product['description']),
                        const SizedBox(height: 6),
                        Text(
                          'Price: ${product['price']}',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
=======
        title: const Text('مسبحة إلكترونية'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 165, 243, 235),
        foregroundColor: const Color.fromARGB(255, 0, 0, 0),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              const SizedBox(height: 10),
              buildTasbeehRow(
                "سبحان الله",
                subhan,
                () {
                  setState(() => subhan++);
                },
                () {
                  setState(() => subhan = 0);
                },
              ),
              const SizedBox(height: 20),
              buildTasbeehRow(
                "الحمدلله",
                hamd,
                () {
                  setState(() => hamd++);
                },
                () {
                  setState(() => hamd = 0);
                },
              ),
              const SizedBox(height: 20),
              buildTasbeehRow(
                "الله أكبر",
                akbar,
                () {
                  setState(() => akbar++);
                },
                () {
                  setState(() => akbar = 0);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTasbeehRow(
    String title,
    int count,
    VoidCallback onAdd,
    VoidCallback onReset,
  ) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text('$count', style: const TextStyle(fontSize: 36)),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: onAdd,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 239, 241, 241),
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(14),
              ),
              child: const Text("➕", style: TextStyle(fontSize: 20)),
            ),
            const SizedBox(width: 12),
            ElevatedButton(
              onPressed: onReset,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 255, 254, 253),
                shape: const CircleBorder(),
                padding: const EdgeInsets.all(14),
              ),
              child: const Text("🔁", style: TextStyle(fontSize: 20)),
            ),
          ],
        ),
      ],
    );
  }
>>>>>>> 3a0b84f1862f644bf21a51b34de811fd0f592bea
}
