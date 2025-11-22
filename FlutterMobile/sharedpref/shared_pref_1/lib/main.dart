import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final _usernameController = TextEditingController();
  String? _savedUsername;

  Future<void> _saveUsername() async {
    //Name value
    final username = _usernameController.text;

    //Call Sharedpref
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('username', username);
  }

  Future<void> _loadUsername() async {
    final prefs = await SharedPreferences.getInstance();
    _savedUsername = prefs.getString('username');
    setState(() {
      
    });
  }

  //Call at first
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _loadUsername();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('SharedPreferences Example')),
        body: Column(
          children: [
            TextField(
              controller: _usernameController,
              decoration: const InputDecoration(labelText: 'Username'),
            ),
            SizedBox(height: 20.0,),
            ElevatedButton(
                onPressed: _saveUsername, child: const Text('Save username')),
            if (_savedUsername != null) Text('Saved Username: $_savedUsername')
          ],
        ),
      ),
    );
  }
}
