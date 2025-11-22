import 'dart:developer';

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
    log('localOrders : $localOrders');
    if (localOrders == null || localOrders.isEmpty) {
      _keys = ['Item 1', 'Item 2', 'nnnnn'];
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
    // log('check listOfData : $listOfData');
    return listOfData.firstWhere((data) => data['id'] == key,
        orElse: () => defaultMap);
  }

  // @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   // getSavedOrders().then((_) {
  //   //   setState(() {});
  //   // });
  //   // log('check key : $_keys');
  //   // log('check listOfData : $_keys');
  // }

  @override
  void initState() {
    // // TODO: implement initState
    final arg = (ModalRoute.of(context)?.settings.arguments ??
        <String, dynamic>{}) as Map;
    _keys = arg['key'] as List<String>;
    log("arguments arg : $arg");
    log("_keys in AnotherScreen initState: $_keys");
    super.initState();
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
                      // log('check key in List $key');
                      // log('check data in List $data');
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
            Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => ReorderableScreen()))
                .then((value) => () {
                      getSavedOrders();
                      log('check key : $_keys');
                      setState(() {});
                    });
          },
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ));
  }
}
