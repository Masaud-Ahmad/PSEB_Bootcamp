import 'package:flutter/material.dart';

class ReadScreen extends StatefulWidget {
  const ReadScreen({super.key});

  @override
  State<ReadScreen> createState() => _ReadScreenState();
}

class _ReadScreenState extends State<ReadScreen> {
  // Dummy book details
  final List<Map<String, dynamic>> books = const [
    {
      'name': 'Atomic Habits',
      'author': 'James Clear',
      'price': 1200,
      'image':
          'https://images.unsplash.com/photo-1544947950-fa07a98d237f?w=500',
    },
    {
      'name': 'The Alchemist',
      'author': 'Paulo Coelho',
      'price': 950,
      'image':
          'https://images.unsplash.com/photo-1512820790803-83ca734da794?w=500',
    },
    {
      'name': 'Rich Dad Poor Dad',
      'author': 'Robert Kiyosaki',
      'price': 1100,
      'image':
          'https://images.unsplash.com/photo-1543002588-bfa74002ed7e?w=500',
    },
    {
      'name': 'Think Like a Monk',
      'author': 'Jay Shetty',
      'price': 1350,
      'image':
          'https://images.unsplash.com/photo-1519682337058-a94d519337bc?w=500',
    },
    {
      'name': 'Psychology of Money',
      'author': 'Morgan Housel',
      'price': 1000,
      'image':
          'https://images.unsplash.com/photo-1516979187457-637abb4f9353?w=500',
    },
    {
      'name': 'The Great Gatsby',
      'author': 'F. Scott Fitzgerald',
      'price': 850,
      'image':
          'https://images.unsplash.com/photo-1513001900722-370f803f498d?w=500',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F6FA),
        elevation: 0,
        title: const Text(
          'Book Store',
          style: TextStyle(
            color: Color(0xFF202B50),
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 18),
            child: Icon(
              Icons.menu_book_rounded,
              color: Color(0xFF536DFE),
              size: 28,
            ),
          ),
        ],
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Explore our collection',
              style: TextStyle(color: Colors.grey, fontSize: 15),
            ),
          ),

          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'Available Books',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF202B50),
              ),
            ),
          ),

          const SizedBox(height: 15),

          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              itemCount: books.length,

              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 0.62,
              ),

              itemBuilder: (context, index) {
                final book = books[index];

                return Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Book picture
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(18),
                          ),
                          child: Image.network(
                            book['image'],
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return const Center(
                                child: Icon(Icons.menu_book, size: 50),
                              );
                            },
                          ),
                        ),
                      ),

                      // Book details
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              book['name'],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF202B50),
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              'By ${book['author']}',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.grey,
                              ),
                            ),

                            const SizedBox(height: 12),

                            Text(
                              'Rs. ${book['price']}',
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF536DFE),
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
          ),
        ],
      ),
    );
  }
}
