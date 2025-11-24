import 'package:flutter/material.dart';
import 'listView.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            'Food Menu Customize',
            style: TextStyle(
              fontStyle: FontStyle.italic,
              fontSize: 30,
              color: Colors.white,
            ),
          ),
          backgroundColor: Color.fromARGB(255, 212, 9, 9),
          centerTitle: true,
        ),
        body: Listview(),
      ),
    );
  }
}
