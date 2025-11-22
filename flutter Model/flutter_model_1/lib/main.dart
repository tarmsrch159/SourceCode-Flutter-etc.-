import 'package:flutter/material.dart';
import 'package:flutter_model_1/model/usersModel.dart';
import 'package:flutter_model_1/postWidget/postWidget.dart';
import 'package:flutter_model_1/screen/first_screen.dart';
import 'package:flutter_model_1/screen/second_screen.dart';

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
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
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
  int _selectedIndex = 0;

  static final List<Widget> _widgetOptions = <Widget>[
    postWidget(),
    firstScreen(),
    secondScreen()
  ];

  // void _onItemTapped(int index) {
  //   if (index == 0) {
  //     Navigator.pushReplacement(
  //         context,
  //         MaterialPageRoute(
  //             builder: (context) => MyHomePage(title: 'Home Screen')));
  //   } else {
  //     setState(() {
  //       _selectedIndex = index;
  //     });
  //     Navigator.push(context,
  //         MaterialPageRoute(builder: (context) => _widgetOptions[index]));
  //   }
  // }

   void _onItemTapped(int index) {
   
      setState(() {
        _selectedIndex = index;
      });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        title: Text(widget.title),
      ),
      body: Container(padding: EdgeInsets.all(20.0), child: _widgetOptions.elementAt(_selectedIndex)),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home Screen',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'First Screen',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Second',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.amber[800],
        unselectedItemColor: Colors.black,
        onTap: _onItemTapped,
      ),
      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
