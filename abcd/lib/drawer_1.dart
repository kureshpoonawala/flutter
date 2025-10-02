import 'package:abcd/drawer_2.dart';
import 'package:flutter/material.dart';

class drawer_1 extends StatelessWidget {
  const drawer_1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        title: Text("DRAWER-PAGE",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold
          ),
        ),
        centerTitle: true,
      ),
      drawer: drawer_2(),
    );
  }
}
