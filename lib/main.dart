//import 'dart:ui';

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
                      Stack( children: [
                        Image.asset(
                          'images/sushi.jpg',
                          semanticLabel: "Sushi on a table",
                          scale: 30,
                        ),
                        const Positioned(
                          top: 8,
                          right: 8,
                          child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 28,
                          )
                        )
                      ]),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
                Card(
                  child: Column(
                    children: [
                      Stack( children: [
                        Image.asset(
                          'images/Nuggets.jpg',
                          semanticLabel: "Nuggets",
                          scale: 30,
                        ),
                        const Positioned(
                            top: 8,
                            right: 8,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 28,
                            )
                        )
                      ]),
                      Text("Nuggets")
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
                      Stack( children: [
                        Image.asset(
                          'images/Ribs.jpg',
                          semanticLabel: "Ribs",
                          scale: 12,
                        ),
                        const Positioned(
                            top: 8,
                            right: 8,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 28,
                            )
                        )
                      ]),
                      Text("Ribs")
                    ],
                  ),
                ),
                Card(
                  child: Column(
                    children: [
                      Stack( children: [
                        Image.asset(
                          'images/Burger.jpg',
                          semanticLabel: "Burger",
                          scale: 20,
                        ),
                        const Positioned(
                            top: 8,
                            right: 8,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 28,
                            )
                        )
                      ]),
                      Text("Burger")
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
                      Stack( children: [
                        Image.asset(
                          'images/pizza.jpg',
                          semanticLabel: "Pizza",
                          scale: 30,
                        ),
                        const Positioned(
                            top: 8,
                            right: 8,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 28,
                            )
                        )
                      ]),
                      Text("Pizza")
                    ],
                  ),
                ),
                Card(
                  child: Column(
                    children: [
                      Stack( children: [
                        Image.asset(
                          'images/Icecream.jpg',
                          semanticLabel: "Ice-cream",
                          scale: 20,
                        ),
                        const Positioned(
                            top: 8,
                            right: 8,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 28,
                            )
                        )
                      ]),
                      Text("Icecream")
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
                      Stack( children: [
                        Image.asset(
                          'images/sushi.jpg',
                          semanticLabel: "Sushi on a table",
                          scale: 30,
                        ),
                        const Positioned(
                            top: 8,
                            right: 8,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 28,
                            )
                        )
                      ]),
                      Text("Sushi on a table")
                    ],
                  ),
                ),
                Card(
                  child: Column(
                    children: [
                      Stack( children: [
                        Image.asset(
                          'images/sushi.jpg',
                          semanticLabel: "Sushi on a table",
                          scale: 30,
                        ),
                        const Positioned(
                            top: 8,
                            right: 8,
                            child: Icon(
                              Icons.favorite_border,
                              color: Colors.white,
                              size: 28,
                            )
                        )
                      ]),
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
      bottomNavigationBar: NavigationBar(
        backgroundColor: Colors.white,
        indicatorColor: Colors.black,
        selectedIndex: 2, // index of the active icon
        onDestinationSelected: (int index) {
          // handle navigation here
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: Colors.white),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.search_outlined),
            selectedIcon: Icon(Icons.search, color: Colors.white),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite, color: Colors.white),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.chat_bubble_outline),
            selectedIcon: Icon(Icons.chat_bubble, color: Colors.white),
            label: '',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: Colors.white),
            label: '',
          ),
        ],
      ),
    );
  }
}
