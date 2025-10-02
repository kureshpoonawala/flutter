import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class drawer_2 extends StatelessWidget {
  const drawer_2({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
        backgroundColor: Colors.red,
      width: 250,
      child: Column(
        children: [
          SizedBox(height: 30,),
          CircleAvatar(
            radius: 40,
            child:Icon(Icons.camera_alt_outlined),
          ),
          Text("KURESH"),
          Text("kureshpoonawala384@gmail.com"),
          Divider(color: Colors.black,),
          ListTile(
            leading: Icon(Icons.home_filled),
            title: Text("HOME"),
            trailing: Icon(Icons.arrow_forward),
          ),
          ListTile(
            leading: Icon(Icons.category_outlined),
            title: Text("CATEGORY"),
            trailing: Icon(Icons.arrow_forward),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text("SETTINGS"),
            trailing: Icon(Icons.arrow_forward),
          ),
          ListTile(
            leading: Icon(Icons.help),
            title: Text("HELP"),
            trailing: Icon(Icons.arrow_forward),
          ),
          ListTile(
            leading: Icon(Icons.logout),
            title: Text("LOGOUT"),
          ),
        ],
      ),
    );
  }
}
