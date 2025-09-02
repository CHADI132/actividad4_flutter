import 'package:flutter/material.dart';

class MaterialApp extends StatelessWidget {
  const MaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 500,
      height: 125,
      color: Colors.cyanAccent,

      child: Row(
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            // crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.max,
          
            children: [
              Text("Appbay",
              style: TextStyle(fontSize: 22,color:Colors.white ),),
            ],
            
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Container(
                margin: const EdgeInsets.all(10.0),
                color: Colors.amber[600],
                width: 48.0,
                height: 48.0,
              ),
              Container(
                margin: const EdgeInsets.all(10.0),
                color: Colors.amber[600],
                width: 48.0,
                height: 48.0,
              ),
              Container(
                margin: const EdgeInsets.all(10.0),
                color: Colors.amber[600],
                width: 48.0,
                height: 48.0,
              ),
            ],
          ),

        ],
      ),

    );
  }
}