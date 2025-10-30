import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Product Listing',
      home: ProductListScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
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
}
