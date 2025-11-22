import 'dart:io';

import 'package:hive/hive.dart';

abstract class BasePinCodeStorageRepository {
  Future<Box> openBox();
  List<dynamic> getWhiteList(Box box);
  Future<void> addDataToWishList(Box box, id, data);
  Future<void> removeDataFromWishList(Box box, id);
  Future<void> clearWishList(Box box);
  Map<dynamic, dynamic> getList(Box box, id);
}
