import 'package:flutter/material.dart';

void main (){
  runApp(MyApp());
}

class Userdata {
 Map <String,List<Map<String,String>>> userData={
  "users":[
    {
      "name":"Ajmal",
      "email":"ajmal@gmail.com",
      "phone":"9876543210",
    },
    {
      "name":"Rahul",
      "email":"rahul@gmail.com",
      "phone":"9876543210" 
    },
    {
      "name":"Sneha",
      "email":"sneha@yahoo.com",
      "phone":"9876543212"
    }
    ,
    {
      "name":"Amit",
      "email":"amit@gmail.com",
      "phone":"9876543213"
    },
    {
      "name":"Priya",
      "email":"priya@outlook.com",
      "phone":"9876543214"
    },
    {
      "name":"Vishal",
      "email":"vishal@yahoo.com",
      "phone":"9876543215"
    },
    {
      "name":"Neha",
      "email":"neha@gmail.com",
      "phone":"9876543216"
    },
    {
      "name":"Kiran",
      "email":"kiran@outlook.com",
      "phone":"9876543217"
    },
    {
      "name":"Amit",
      "email":"amit@gmail.com",
      "phone":"9876543213"
    },
    {
      "name":"Priya",
      "email":"priya@outlook.com",
      "phone":"9876543214"
    }
    ]
   };
  }  

class MyApp extends StatelessWidget {
   MyApp({super.key});

  final Userdata data =Userdata();

  @override
  Widget build(BuildContext context) {
    final users = data.userData ["users"]!;
    final uniqueUsers ={
      for (var u in users)u["email"]!:u
    }.values.toList();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: Text("Users and Datas")),
        body:ListView.builder(
          itemCount: uniqueUsers.length,
          itemBuilder: (context,  index){
            final user = uniqueUsers[index];
            return Card(
              margin: EdgeInsets.symmetric(horizontal: 10,vertical: 5),
              child: ListTile(
                leading: Icon(Icons.person),
                title: Text(user["name"]!),
                subtitle: Text("${user["email"]}\n${user["phone"]}"),
                isThreeLine: true,
              ),
            );
          })
      ),
    );
  }
}
