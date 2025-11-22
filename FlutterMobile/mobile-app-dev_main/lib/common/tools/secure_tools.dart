import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FlutterSecureTools {
  Future<void> secureWirteValue({required key, required value}) async {
    const storage = FlutterSecureStorage();

    // / Write value
    await storage.write(key: key, value: value);
  }

  Future<String> secureReadValue({required key}) async {
    const storage = FlutterSecureStorage();

    // Read value
    String? value = await storage.read(key: key);

    return value ?? '';
  }
}
