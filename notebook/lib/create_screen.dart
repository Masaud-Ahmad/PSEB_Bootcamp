import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class CreateScreen extends StatefulWidget {
  const CreateScreen({super.key});

  @override
  State<CreateScreen> createState() => _CreateScreenState();
}

class _CreateScreenState extends State<CreateScreen> {
  // TextField Controllers
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final authorController = TextEditingController();
  final imageController = TextEditingController();

  // Add Book Function
  Future<void> addBook() async {
    // Check that all fields are filled
    if (nameController.text.isEmpty ||
        priceController.text.isEmpty ||
        authorController.text.isEmpty ||
        imageController.text.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));

      return;
    }

    try {
      // Add book data to Firestore
      await FirebaseFirestore.instance.collection('books').add({
        'name': nameController.text.trim(),
        'price': double.parse(priceController.text.trim()),
        'author': authorController.text.trim(),
        'image': imageController.text.trim(),

        'createdAt': FieldValue.serverTimestamp(),
      });

      // Show success message
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Book Added Successfully!")));

      // Clear fields
      nameController.clear();
      priceController.clear();
      authorController.clear();
      imageController.clear();
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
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
        title: const Text("Add New Book"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            const Icon(Icons.library_add, size: 85, color: Colors.blue),

            const SizedBox(height: 20),

            const Text(
              "Add Your Book",
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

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

              keyboardType: TextInputType.url,

              decoration: const InputDecoration(
                labelText: "Book Image URL",
                prefixIcon: Icon(Icons.image),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 30),

            // Add Button
            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: addBook,

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),

                child: const Text("Add Book", style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
