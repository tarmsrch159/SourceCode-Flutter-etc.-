import 'dart:convert';

import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../repositories/pincode/pincode_repository.dart';
import '../helper/general_helper.dart';

class HiveTools {
  // * Save pin code
  Future<void> savePincode(pincode) async {
    await Hive.initFlutter();

    /// Save notification notification.
    /// Open hive notification.
    PinCodeStorageRepository? pinCodeStorageRepository =
        PinCodeStorageRepository();

    /// Open Box
    Box box = await pinCodeStorageRepository.openBox();
    await pinCodeStorageRepository
        .addDataToWishList(box, "pincode", {'value': pincode});
  }

  // * Remove pincode
  Future<void> removePincode() async {
    await Hive.initFlutter();

    /// Save notification notification.
    /// Open hive notification.
    PinCodeStorageRepository? pinCodeStorageRepository =
        PinCodeStorageRepository();
    Box box = await pinCodeStorageRepository.openBox();
    await pinCodeStorageRepository.removeDataFromWishList(box, "pincode");
  }

  // * Get pincode
  Future<String> getPincode() async {
    String pincode = "";
    await Hive.initFlutter();

    /// Save notification notification.
    /// Open hive notification.
    PinCodeStorageRepository? pinCodeStorageRepository =
        PinCodeStorageRepository();
    Box box = await pinCodeStorageRepository.openBox();
    var pincodeList = pinCodeStorageRepository.getWhiteList(box);

    printLoggerDev("pincode_list : ${pincodeList}");
    if (pincodeList.isNotEmpty) {
      pincode = pincodeList[0]['value'] ?? "";
    }
    printLoggerDev("pincode pincode: ${pincode}");

    return pincode;
  }
}
