import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'base_pincode_storage_repository.dart';

class PinCodeStorageRepository extends BasePinCodeStorageRepository {
  late String boxName = "wishlist_pincode";

  @override
  Future<void> addDataToWishList(Box box, id, data) async {
    print(
        'PinCodeStorageRepository addDataToWishList id : ${id} , data : ${jsonEncode(data)}');
    await box.put(id, data);
  }

  @override
  Future<void> clearWishList(Box box) async {
    await box.clear();
  }

  @override
  List<dynamic> getWhiteList(Box box) {
    return box.values.toList();
  }

  @override
  Future<Box> openBox() async {
    // await Hive.initFlutter();
    Box? box = await Hive.openBox<Map>(boxName);
    return box;
  }

  @override
  Future<void> removeDataFromWishList(Box box, id) async {
    box.delete(id);
  }

  @override
  Map getList(Box box, id) {
    final getList = box.get(id);
    return getList;
  }
}
