import 'package:flutter/material.dart';

class Nineteenclass extends StatelessWidget {
  const Nineteenclass({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> stationery = [
      {
        'name': 'Notebook',
        'price': 250,
        'image':
            'https://images.unsplash.com/photo-1531346878377-a5be20888e57?w=400',
      },
      {
        'name': 'Ballpoint Pen',
        'price': 50,
        'image':
            'https://images.unsplash.com/photo-1583485088034-697b5bc54ccd?w=400',
      },
      {
        'name': 'Pencil',
        'price': 30,
        'image':
            'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=400',
      },
      {
        'name': 'School Bag',
        'price': 1500,
        'image':
            'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400',
      },
      {
        'name': 'Color Pencils',
        'price': 350,
        'image':
            'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=400',
      },
      {
        'name': 'Calculator',
        'price': 1200,
        'image':
            'https://images.unsplash.com/photo-1587145820266-a5951ee6f620?w=400',
      },
      {
        'name': 'Ruler',
        'price': 40,
        'image':
            'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=400',
      },
      {
        'name': 'Marker',
        'price': 100,
        'image':
            'https://images.unsplash.com/photo-1513364776144-60967b0f800f?w=400',
      },
    ];

    return Scaffold(
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
        ),
        itemBuilder: (context, index) {
          final item = stationery[index];
          return Container(
            child: Column(
              children: [
                Expanded(
                  child: Image.network(item['image'], fit: BoxFit.cover),
                ),

                Text(item['name']),

                Text('Rs. ${item['price']}'),
              ],
            ),
          );
        },
      ),
    );
  }
}
