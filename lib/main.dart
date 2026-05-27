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
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("Favorite Recipes"),
      ),
      bottomNavigationBar: BottomNavigationBar(
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home), label: "Home"),
            BottomNavigationBarItem(
                icon: Icon(Icons.search), label: "Search"),
            BottomNavigationBarItem(
                icon: Icon(Icons.favorite), backgroundColor: Colors.black, label: "Favorite"),
            BottomNavigationBarItem(
                icon: Icon(Icons.chat_bubble), label: "Chats"),
            BottomNavigationBarItem(
                icon: Icon(Icons.account_circle_outlined), label: "Account"),

          ]),
      body: Center(
        child:
        Row(children: [
          Spacer(flex:1 ),
          Expanded(flex: 5,
            child:
              Column(
                crossAxisAlignment: .start,
                mainAxisAlignment: .spaceEvenly,
                  children: [
                    Expanded(flex: 1, child: Text(""),),

                    Text("Favorite Recipies", style: TextStyle(
                        color: Colors.black, fontSize: 40.0),),

                    Expanded(flex: 1, child: Text(""),),

                    Row(mainAxisAlignment: .start,children: [
                      //heereeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee
                    ])
                  ],
              )
          )
        ]
          
        ),
      ),
    );
  }
}
