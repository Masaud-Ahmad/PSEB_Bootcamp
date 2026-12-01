import 'package:flutter/material.dart';

class MyContainer extends StatelessWidget {
  const MyContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            decoration: BoxDecoration(
              color: Colors.pink,
              border: Border.all(width: 3),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [BoxShadow(blurRadius: 8, offset: Offset(20, 40))],
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [Text("First"), Text("Second"), Text("Third")],
            ),
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.pink,
              border: Border.all(width: 3),
              borderRadius: BorderRadius.circular(22),
              boxShadow: [BoxShadow(blurRadius: 8, offset: Offset(20, 40))],
            ),

            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.center,

              children: [Text("First"), Text("Second"), Text("Third")],
            ),
          ),
        ],
      ),
    );
  }
}
