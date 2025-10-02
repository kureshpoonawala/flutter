import 'package:abcd/category_drawer.dart';
import 'package:abcd/help_drawer.dart';
import 'package:abcd/home_drawer.dart';
import 'package:abcd/log_out.dart';
import 'package:abcd/setting_drawer.dart';
import 'package:flutter/material.dart';

class task_drawer2 extends StatelessWidget {
  const task_drawer2({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.blue,
      width: 260,
      child: Column(
        children: [
          SizedBox(height: 30,),
          ListTile(
            leading: CircleAvatar(
              radius: 20,
              child: Icon(Icons.camera_alt_outlined),
            ),
            title: Text("KURESH"),
            subtitle: Text("kureshpoonawala384@gmail.com"),
          ),
          Divider(color: Colors.black,),
          ListTile(
            onTap: (){
              Navigator.pop(context);
               Navigator.push(context, MaterialPageRoute(builder: (context)=>home_drawer()));
            },
            leading: Icon(Icons.home),
            title: Text("HOME"),
            trailing: Icon(Icons.arrow_forward),
          ),
          ListTile(
            onTap: (){
               Navigator.pop(context);
               Navigator.push(context, MaterialPageRoute(builder: (context)=>category()));
            },
            leading: Icon(Icons.category_outlined),
            title: Text("CATEGORY"),
            trailing: Icon(Icons.arrow_forward),
          ),
          ListTile(
            onTap: (){
               Navigator.pop(context);
               Navigator.push(context, MaterialPageRoute(builder: (context)=>setting()));
            },
            leading: Icon(Icons.settings),
            title: Text("SETTINGS"),
            trailing: Icon(Icons.arrow_forward),
          ),
          ListTile(
            onTap: (){
               Navigator.pop(context);
               Navigator.push(context, MaterialPageRoute(builder: (context)=>help()));
            },
            leading: Icon(Icons.settings),
            title: Text("HELP"),
            trailing: Icon(Icons.arrow_forward),
          ),
          ListTile(
            onTap: (){
               Navigator.pop(context);
               Navigator.push(context, MaterialPageRoute(builder: (context)=>logout()));
            },
            leading: Icon(Icons.settings),
            title: Text("LOGOUT"),
            trailing: Icon(Icons.arrow_forward),
          ),
        ],
      ),
    );
  }
}
