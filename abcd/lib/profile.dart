import 'package:flutter/material.dart';

class profile1 extends StatelessWidget {
  const profile1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.redAccent,
        title: Text("PROFILE_PAGE",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30,
            color: Colors.white
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Text("This is my Profile-Page",
            style: TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold
            ),
          ),
        ],
      ),
    );
  }
}
