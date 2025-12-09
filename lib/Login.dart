import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'Registration.dart';
import 'home.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  TextEditingController name = TextEditingController();
  TextEditingController password = TextEditingController();

  void _login() async {
    try {
      UserCredential user = await FirebaseAuth.instance
          .signInWithEmailAndPassword(
        email: name.text.trim(),
        password: password.text.trim(),
      );

      if (user != null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Registration Successful")));

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Login()),
        );
      }
    } on FirebaseException {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Some error is coming from the server")),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Login page"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      backgroundColor: Colors.blueGrey.shade100,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextFormField(
              controller: name,
              decoration: InputDecoration(
                labelText: "Enter username",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),
            TextFormField(
              controller: password,
              decoration: InputDecoration(
                labelText: "Enter password",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            ElevatedButton(onPressed: _login, child: Text("Login")),
            SizedBox(height: 20),

            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Registration()),
                );
              },
              child: RichText(
                text: TextSpan(
                  text: 'Dont Have an account ',
                  style: TextStyle(fontSize: 20, color: Colors.black),
                  children: const <TextSpan>[
                    TextSpan(
                      text: 'Register',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            ElevatedButton.icon(
              onPressed: _googleLogin,
              label: Text("Login with google"),
              icon: Icon(Icons.add_a_photo),
            ),
          ],
        ),
      ),
    );
  }

  void _googleLogin() async {
    try {
      GoogleSignInAccount? account = await GoogleSignIn().signIn();
      print(account?.displayName);
      print(account?.email);
      print(account?.photoUrl);

      if (account == null) {

        return;
      }


      GoogleSignInAuthentication user = await account.authentication;

      OAuthCredential credential= await GoogleAuthProvider.credential(accessToken: user.accessToken,idToken: user.idToken);

      UserCredential firebaseUser=await FirebaseAuth.instance.signInWithCredential(credential);

      if(firebaseUser!=null)
      {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Google login Successful")));
        Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>Login()));
      }
      else{
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Google login Failed")));
      }


    }on FirebaseException {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error from firebase")));

    }

    catch (e) {}
  }
}

class Home {

}