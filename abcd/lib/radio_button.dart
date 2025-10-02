import 'package:flutter/material.dart';

class radio extends StatefulWidget {
  const radio({super.key});

  @override
  State<radio> createState() => _radioState();
}

class _radioState extends State<radio> {

  String gen="";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlueAccent,
        title: Text("HOMEPAGE",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Colors.white
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Text("Male",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                Radio(value: "male", groupValue: gen, onChanged: (v){
                  setState(() {
                    gen=v!;
                  });
                }),
                Text("Female",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                Radio(value: "female", groupValue: gen, onChanged: (v){
                  setState(() {
                    gen=v!;
                  });
                }),
              ],

            ),
          ),
        ],
      ),
    );
  }
}
