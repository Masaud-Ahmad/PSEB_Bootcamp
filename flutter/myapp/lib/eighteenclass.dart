import 'package:flutter/material.dart';

class EighteenclassStationeryActivity extends StatelessWidget {
  const EighteenclassStationeryActivity({super.key});

  // Product names and images
  final List<Map<String, String>> products = const [
    {'name': 'Book', 'image': 'assets/images/book.jpg'},
    {'name': 'Notebook', 'image': 'assets/images/notebook.jpg'},
    {'name': 'Pen', 'image': 'assets/images/Pen.jpg'},
    {'name': 'Pencil', 'image': 'assets/images/pencil.jpg'},
    {'name': 'Ruler', 'image': 'assets/images/ruler.jpg'},
  ];

  // Product colors
  final List<Color> colors = const [
    Colors.red,
    Colors.blue,
    Colors.black,
    Colors.yellow,
    Colors.blue,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F5F9),

      appBar: AppBar(
        title: const Text(
          "Stationery Shop",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),

      body: ListView(
        padding: const EdgeInsets.all(15),
        children: [
          // Ruler
          Container(
            height: 190,
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(
              color: colors[0],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Expanded(child: Image.asset(products[0]['image']!)),
                Text(
                  products[0]['name']!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),

          // Pencil
          Container(
            height: 190,
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(
              color: colors[1],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Expanded(child: Image.asset(products[1]['image']!)),
                Text(
                  products[1]['name']!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),

          // Book
          Container(
            height: 190,
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(
              color: colors[2],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Expanded(child: Image.asset(products[2]['image']!)),
                Text(
                  products[2]['name']!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),

          // Pen
          Container(
            height: 190,
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(
              color: colors[3],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Expanded(child: Image.asset(products[3]['image']!)),
                Text(
                  products[3]['name']!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),

          // Notebook
          Container(
            height: 190,
            margin: const EdgeInsets.only(bottom: 18),
            decoration: BoxDecoration(
              color: colors[4],
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Expanded(child: Image.asset(products[4]['image']!)),
                Text(
                  products[4]['name']!,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
