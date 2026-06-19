import 'package:flutter/material.dart';
import 'package:encrypted_shared_preferences/encrypted_shared_preferences.dart';
import 'ProfilePage.dart';
import 'ListPage.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo Chase Loucks',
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
  // Controllers for username + password fields
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  // Encrypted storage instance
  final EncryptedSharedPreferences encryptedPrefs = EncryptedSharedPreferences();

  // Save both username + password
  Future<void> _saveCredentials(String username, String password) async {
    await encryptedPrefs.setString('username', username);
    await encryptedPrefs.setString('password', password);
  }

  // Clear all saved values
  Future<void> _clearCredentials() async {
    await encryptedPrefs.clear();
  }

  // Load saved values and place them back into the text fields
  Future<void> _loadCredentials() async {
    String? username = await encryptedPrefs.getString('username');
    String? password = await encryptedPrefs.getString('password');

    if (username != null && password != null) {
      setState(() {
        usernameController.text = username;
        passwordController.text = password;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Previous login loaded')),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _loadCredentials(); // Load saved login on startup
  }

  double myFontSize = 30.0;
  late TextStyle _myFontStyle = TextStyle(fontSize: myFontSize);

  TextStyle _setNewValue(double newSize) {
    _myFontStyle = TextStyle(fontSize: newSize);
    return _myFontStyle;
  }

  String label = 'Three QuestionMarks';
  String source = 'images/question-mark.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 200),

            // Username field
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'Login',
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            // Password field
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                controller: passwordController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
            ),

            // Login button with AlertDialog
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () async {
                  if (passwordController.text == 'asdf') {
                    setState(() {
                      source = 'images/idea.png';
                      label = 'Lightbulb';
                    });

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Welcome Back ${usernameController.text}!')),
                    );

                    // Navigate to ProfilePage after successful login
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProfilePage(loginName: usernameController.text),
                      ),
                    );
                  } else {
                    setState(() {
                      source = 'images/stop.png';
                      label = 'Stopsign';
                    });
                  }

                  //pop up
                  showDialog(
                    context: context,
                    builder: (context) => AlertDialog(
                      title: const Text('Save login info?'),
                      content: const Text(
                        'Would you like to save your username and password for next time?',
                      ),
                      actions: [

                        // Yes button
                        TextButton(
                          onPressed: () {
                            _saveCredentials(
                              usernameController.text,
                              passwordController.text,
                            );
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Credentials saved')),
                            );
                          },
                          child: const Text('Yes'),
                        ),


                        //no button
                        TextButton(
                          onPressed: () {
                            _clearCredentials();
                            setState(() {
                              usernameController.clear();
                              passwordController.clear();
                            });
                            Navigator.pop(context);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Credentials cleared')),
                            );
                          },
                          child: const Text('No'),
                        ),


                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const ListPage()),
                            );
                          },
                          child: const Text("Go to Shopping List"),
                        ),

                      ],
                    ),
                  );
                },
                child: const Text('Login'),
              ),
            ),
            // Image display using the vaiables source (file path), and label (somatics)
            Image.asset(
              source,
              semanticLabel: label,
              width: 300,
              height: 300,
            ),
          ],
        ),
      ),
    );
  }
}