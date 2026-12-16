import 'package:flutter/material.dart';
import 'package:myapp/twentyfour/model.dart';
import 'package:myapp/twentyfour/twentyfourclassprovider.dart';
import 'package:provider/provider.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  // Controllers
  TextEditingController idController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController priceController = TextEditingController();

  @override
  void dispose() {
    idController.dispose();
    nameController.dispose();
    priceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Product List'), backgroundColor: Colors.blue),

      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Product ID
          TextField(
            controller: idController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Product ID',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 15),

          // Product Name
          TextField(
            controller: nameController,
            decoration: InputDecoration(
              labelText: 'Product Name',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 15),

          // Product Price
          TextField(
            controller: priceController,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: 'Product Price',
              border: OutlineInputBorder(),
            ),
          ),

          SizedBox(height: 20),

          ElevatedButton(
            onPressed: () {
              final product = Product(
                id: idController.text,
                name: nameController.text,
                price: double.parse(priceController.text),
              );
              Provider.of<ProductProvider>(
                context,
                listen: false,
              ).addproduct(product);
            },
            child: Text("Add"),
          ),
        ],
      ),
    );
  }
}
