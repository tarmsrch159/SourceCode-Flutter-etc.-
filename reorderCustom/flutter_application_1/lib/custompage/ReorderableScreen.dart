import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../routes/app_route.dart';

class ReorderableScreen extends StatefulWidget {
  @override
  _ReorderableScreenState createState() => _ReorderableScreenState();
}

class _ReorderableScreenState extends State<ReorderableScreen> {
  List<String> _itSkills = ['Item 1', 'Item 2', 'Item 3'];
  List<String> _keys = [];

  @override
  void initState() {
    super.initState();
    _keys = _itSkills.map((e) => e).toList();
    log('Check data in _keys : $_keys');
  }

  Future<void> saveOrders(List<String> keys) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setStringList('order_key', keys);
  }

  void onReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final String item = _keys.removeAt(oldIndex);
    _keys.insert(newIndex, item);
    _itSkills = _keys.toList();
    saveOrders(_keys);
    log('Newdata in _keys: $_keys');
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () async {
              log('_keys is passed to another page: $_keys');
              await Navigator.pushNamed(context, Routes.anotherpagePath,
                  arguments: {'key': _keys});
              setState(() {});
            },
          ),
          title: Text('Reorderable List'),
        ),
        body: ReorderableListView(
          onReorder: onReorder,
          children: [
            for (final item in _itSkills)
              ReorderableDragStartListener(
                key: ValueKey(item),
                index: _itSkills.indexOf(item),
                child: Card(
                  color: Colors.deepOrangeAccent,
                  elevation: 2,
                  child: ListTile(
                    title: Text(item),
                    leading: const Icon(Icons.code),
                  ),
                ),
              ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            log('_keys is passed to anotherpage : $_keys');

            await Navigator.pushNamed(context, Routes.anotherpagePath,
                arguments: {'key': _keys});
            setState(() {});
          },
          tooltip: 'Increment',
          child: const Icon(Icons.add),
        ));
  }
}
