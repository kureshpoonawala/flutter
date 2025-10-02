import 'package:flutter/material.dart';

class home_submit extends StatefulWidget {
  const home_submit({super.key});

  @override
  State<home_submit> createState() => _home_submitState();
}

class _home_submitState extends State<home_submit> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("HomePage",
          style: TextStyle(color: Colors.white,
              fontSize: 35),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: db.collection("userdata").where(
                  "Uid",isEqualTo: currentUser.currentUser!.uid
              ).snapshots(),
              builder: (context, AsyncSnapshot snapshot) {
                if(snapshot.hasData){
                  return ListView.builder(
                    itemCount: snapshot.data.docs.length,
                    itemBuilder: (context, index) {
                      return ListTile(
                        leading: IconButton(
                          onPressed: (){
                            deletedata(snapshot.data.docs[index].id);
                          },
                          icon: Icon(Icons.delete),
                        ),
                        title: Text("${snapshot.data.docs[index].data()["Email"]}"),
                        subtitle: Text("${snapshot.data.docs[index].data()["Password"]}"),
                        trailing: IconButton(
                          onPressed: ()async{
                            await FirebaseAuth.instance.signOut();
                            Navigator.pushReplacement(context,
                                MaterialPageRoute(builder: (context) => ,));
                          },
                          icon: Icon(Icons.logout_outlined),
                        ),
                      );
                    },
                  );
                }
                else{
                  return CircularProgressIndicator();
                }
              },),
          )
        ],
      ),
    );
  }
}

