import 'package:flutter/material.dart';

class checkbox_1 extends StatefulWidget {
  const checkbox_1({super.key});

  @override
  State<checkbox_1> createState() => _checkbox_1State();
}

class _checkbox_1State extends State<checkbox_1> {

  bool check=false;
  bool check1=false;
  bool check_1=false;
  bool check__1=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightBlueAccent,
      body: SafeArea(
        child: Column(
          children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: Center(
                  child: Text("Choose one Car:-",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                ),
              ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("MUSTANG",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                    ),
                ),
            Checkbox(value: check, onChanged: (v){
              setState(() {
                check=v!;
              });
            }
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text("McLAREN",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Checkbox(value: check1, onChanged: (v){
              setState(() {
                check1=v!;
              });
            }
            ),
              ],
            ),
            Row(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("FERRARI",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
            Checkbox(value: check_1, onChanged: (v){
              setState(() {
                check_1=v!;
              });
            }
            ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text("BUGATTI",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Checkbox(value: check__1, onChanged: (v){
                  setState(() {
                    check__1=v!;
                  });
                }
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
