import 'package:abcd/api/controller.dart';
import 'package:flutter/material.dart';

import 'model.dart';

class v_1 extends StatefulWidget {
  const v_1({super.key});

  @override
  State<v_1> createState() => _v_1State();
}

class _v_1State extends State<v_1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home",
          style: TextStyle(
              color: Colors.white
          ),
        ),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
              child: FutureBuilder(
                  future: fetchdata(),
                  builder: (context, AsyncSnapshot snapshot) {
                    if(snapshot.hasData){

                      List <Welcome> welcome = snapshot.data;

                      return ListView.builder(
                          itemCount: welcome.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text("${welcome[index].title}"),

                            ) ;
                          },
                      );
                    }
                    else{
                      return  CircularProgressIndicator();
                    }
                  },
              )
          )
        ],
      ),
    );;
  }
}
