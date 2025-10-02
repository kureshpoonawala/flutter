import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class home_drawer extends StatelessWidget {
  const home_drawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
        title: Text("HOME_DRAWER",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Text("This is my homepage.",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20
              ),
            ),
          ),
          SizedBox(height: 50,),
               Image.asset("images/homepage-content-3.webp"),
        ],
      ),
    );
  }
}
