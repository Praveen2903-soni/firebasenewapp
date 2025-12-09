import 'package:flutter/material.dart';
import 'package:pinput/pinput.dart';
class Otppage extends StatefulWidget {
  const Otppage({super.key});

  @override
  State<Otppage> createState() => _OtppageState();
}

class _OtppageState extends State<Otppage> {

  String _otpCode = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Enter OTP",
          style: TextStyle(color: Colors.black,fontSize:25,fontWeight:FontWeight.bold),
        ),
        // Use flexibleSpace to apply a gradient
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              // Define the colors for your gradient
              colors: [Colors.cyanAccent, Colors.white],
              // Define the start and end points
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Pinput(
              length: 4,
              obscureText: true,
              obscuringCharacter: '●',
              keyboardType: TextInputType.number,
              autofocus: true,

              onCompleted: (value) {
                setState(() {
                  _otpCode = value;
                });
                print("OTP entered is: $_otpCode");
              },
            ),
            SizedBox(height: 30),
            ElevatedButton(
              // 3. Use the stored OTP in the button's onPressed
              onPressed: () {
                print("Verifying OTP: $_otpCode");
                },
              child: Text("Verify"),
            )
          ],
        ),
      ),
    );
  }
}