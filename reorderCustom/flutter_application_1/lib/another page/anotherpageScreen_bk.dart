import 'package:flutter/material.dart';
import 'package:flutter_application_1/custompage/ReorderableScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AnotherScreen extends StatefulWidget {
  @override
  _AnotherScreenState createState() => _AnotherScreenState();
}

class _AnotherScreenState extends State<AnotherScreen> {
  List<String> _keys = [];

  Future<void> getSavedOrders() async {
    final pref = await SharedPreferences.getInstance();
    final localOrders = pref.getStringList('order_key');
    if (localOrders == null || localOrders.isEmpty) {
      _keys = ['Item 1', 'Item 2', 'Item 3'];
      return;
    }
    _keys = localOrders;
  }

  Map<String, dynamic> getOrderData(String key) {
    final defaultMap = {'id': '0', 'name': 'Option 0', 'done': false};
    final listOfData = [
      {'id': 'Item 1', 'name': 'Item 1', 'done': false},
      {'id': 'Item 2', 'name': 'Item 2', 'done': false},
      {'id': 'Item 3', 'name': 'Item 3', 'done': false},
    ];
    return listOfData.firstWhere((data) => data['id'] == key,
        orElse: () => defaultMap);
  }

  @override
  void initState() {
    super.initState();
    getSavedOrders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('Another Screen'),
        ),
        body: FutureBuilder(
            future: getSavedOrders(),
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return CircularProgressIndicator();
              } else if (snapshot.hasError) {
                return Text('Error: ${snapshot.error}');
              } else {
                return SizedBox(
                  height: double.infinity,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: _keys.length,
                    itemBuilder: (context, index) {
                      final key = _keys[index];
                      final data = getOrderData(key);
                      return Card(
                        child: ListTile(
                          title: Text(data['name']),
                          leading: const Icon(Icons.code),
                        ),
                      );
                    },
                  ),
                );
              }
            }),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (context) => ReorderableScreen()));
          },
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ));
  }
}
