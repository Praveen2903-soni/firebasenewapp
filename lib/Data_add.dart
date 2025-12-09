import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
class DataAdd extends StatefulWidget {
  const DataAdd({super.key});

  @override
  State<DataAdd> createState() => _DataAddState();
}

class _DataAddState extends State<DataAdd> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Home page"),
        actions: [
          GestureDetector(
              onTap: ()async{

                await FirebaseAuth.instance.signOut();
                // Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
              },
              child: Icon(Icons.logout_sharp,color: Colors.black,)),
          SizedBox(width: 20,),

        ],
      ),
      backgroundColor: Colors.grey,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: () async{

              final user = <String, dynamic>{
                "first": "Nandu ",
                "last": "vaii",
                "born": 2003,
                "created_At": FieldValue.serverTimestamp()
              };

              User? data=  await FirebaseAuth.instance.currentUser;
              final i=FirebaseFirestore.instance;



              // i.collection("Users").add(user).then((DocumentReference a){
              //      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Stored successfully")));
              // });

              i.collection("users").doc(data?.uid).set(user);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Stored successfully")));
            }, child: Text("Add data")),

            SizedBox(height: 10,),
            ElevatedButton(onPressed: () async{


              User? data=  await FirebaseAuth.instance.currentUser;
              final user = <String, dynamic>{
                "first": "Ak",
                "last": "Khousi",
                "born": 2004,
                "created_At": FieldValue.serverTimestamp()
              };

              final i=FirebaseFirestore.instance;

              i.collection("users").where('first',isEqualTo: "Nandu");
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Data update")));


              // i.collection("users").doc(data!.uid).delete();
              // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Data deleted")));


              // i.collection("Users").add(user).then((DocumentReference a){
              //      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Stored successfully")));
              // });

              // DocumentSnapshot s= await i.collection("users").doc(data?.uid).get();
              //
              // if(s.exists)
              //   {
              //     print(s.get("first"));
              //   }
              // ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Stored successfully")));
            }, child: Text("Update")),

          ],
        ),
      ),
    );
  }
}