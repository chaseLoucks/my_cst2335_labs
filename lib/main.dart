import 'dart:ui';

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // The title on the page
            Text(
              "Favorite Recipies",
              style: TextStyle(color: Colors.black, fontSize: 40),
            ),

            //spacing between title and cards
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Card(
                  child: Column(
                    children: [
                      Image.asset(
                        'images/sushi1.jpg',
                        semanticLabel: "Sushi on a table",
                        scale: 30,
                      ),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
                Card(
                  child: Column(
                    children: [
                      Image.asset(
                        'images/sushi1.jpg',
                        semanticLabel: "Sushi on a table",
                        scale: 30,
                      ),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
              ],
            ),

            //spacer betwenn cards
            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Card(
                  child: Column(
                    children: [
                      Image.asset(
                        'images/sushi1.jpg',
                        semanticLabel: "Sushi on a table",
                        scale: 30,
                      ),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
                Card(
                  child: Column(
                    children: [
                      Image.asset(
                        'images/sushi1.jpg',
                        semanticLabel: "Sushi on a table",
                        scale: 30,
                      ),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
              ],
            ),

            //spacer betwenn cards
            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Card(
                  child: Column(
                    children: [
                      Image.asset(
                        'images/sushi1.jpg',
                        semanticLabel: "Sushi on a table",
                        scale: 30,
                      ),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
                Card(
                  child: Column(
                    children: [
                      Image.asset(
                        'images/sushi1.jpg',
                        semanticLabel: "Sushi on a table",
                        scale: 30,
                      ),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
              ],
            ),

            //spacer betwenn cards
            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Card(
                  child: Column(
                    children: [
                      Image.asset(
                        'images/sushi1.jpg',
                        semanticLabel: "Sushi on a table",
                        scale: 30,
                      ),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
                Card(
                  child: Column(
                    children: [
                      Image.asset(
                        'images/sushi1.jpg',
                        semanticLabel: "Sushi on a table",
                        scale: 30,
                      ),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
          ),
      ),
    );
  }
}
