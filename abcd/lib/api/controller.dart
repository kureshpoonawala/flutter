import 'package:http/http.dart' as http;

import 'model.dart';

fetchdata() async{

  try{

    final data = await http.get(Uri.parse("https://jsonplaceholder.typicode.com/"));

    if(data.statusCode == 200){

      var response = welcomeFromJson(data.body);

      return response;
    }
    else{
      print("Error....");
    }

  }
  catch(e){
    print(e);
  }

}