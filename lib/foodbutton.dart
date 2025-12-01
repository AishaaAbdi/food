  import 'package:flutter/material.dart';

class Foodbutton extends StatelessWidget {
  final String text;
  const Foodbutton( {super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.black,
          fixedSize: Size(105, 35),
        ),
        child: Text(text,style: TextStyle(fontSize: 16)),
      ),
    );
  }
}
