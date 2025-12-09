import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
class BottomSheet extends StatefulWidget {
  const BottomSheet({super.key});

  @override
  State<BottomSheet> createState() => _BottomSheetState();
}

class _BottomSheetState extends State<BottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(onPressed: (){

          showModalBottomSheet
            (
              showDragHandle: true ,context: context, builder: (context){

            return Container(

            );
          });
        }, child: Text('bottom SHeet',style:
          GoogleFonts.lato(
            color: Colors.black
          )))
      ),
    );
  }
}
