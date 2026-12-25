import 'package:flutter/material.dart';

class UpdateScreen extends StatefulWidget {
  // Four variables from previous screen
  final String name;
  final String price;
  final String author;
  final String image;

  const UpdateScreen({
    super.key,
    required this.name,
    required this.price,
    required this.author,
    required this.image,
  });

  @override
  State<UpdateScreen> createState() => _UpdateScreenState();
}

class _UpdateScreenState extends State<UpdateScreen> {
  // Controllers
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final authorController = TextEditingController();
  final imageController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Show old data in textfields
    nameController.text = widget.name;
    priceController.text = widget.price;
    authorController.text = widget.author;
    imageController.text = widget.image;
  }

  // Update Button Function
  void updateBook() {
    String name = nameController.text;
    String price = priceController.text;
    String author = authorController.text;
    String image = imageController.text;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("$name Updated Successfully")));

    // Later you can send these values to Firestore
  }

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    authorController.dispose();
    imageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Update Book"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Icon(Icons.menu_book, size: 80, color: Colors.blue),

            const SizedBox(height: 25),

            // Book Name
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Book Name",
                prefixIcon: Icon(Icons.book),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Book Price
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Book Price",
                prefixIcon: Icon(Icons.currency_rupee),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Book Author
            TextField(
              controller: authorController,
              decoration: const InputDecoration(
                labelText: "Book Author",
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Book Image URL
            TextField(
              controller: imageController,
              decoration: const InputDecoration(
                labelText: "Book Image URL",
                prefixIcon: Icon(Icons.image),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            // Update Button
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: updateBook,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),

                child: const Text(
                  "Update Book",
                  style: TextStyle(fontSize: 18),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
