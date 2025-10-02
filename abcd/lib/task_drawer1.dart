import 'package:abcd/task_drawer2.dart';
import 'package:flutter/material.dart';

class task_drawer extends StatelessWidget {
  const task_drawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text("Task_drawer",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 30
          ),
        ),
        centerTitle: true,
      ),
      drawer: task_drawer2(),
    );
  }
}
