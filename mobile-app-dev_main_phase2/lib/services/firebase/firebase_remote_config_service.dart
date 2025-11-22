import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';

class FirebaseRemoteConfigKeys {
  static const String welcomeMessage = 'welcome_message';
  static const String testerList = 'tester_list';
  static const String devicePersonalInfo = 'device_personal_info';
  static const String testEnv = 'test_env';
}

class FirebaseRemoteConfigService {
  FirebaseRemoteConfigService._()
      : _remoteConfig = FirebaseRemoteConfig.instance; // MODIFIED

  static FirebaseRemoteConfigService? _instance; // NEW
  factory FirebaseRemoteConfigService() =>
      _instance ??= FirebaseRemoteConfigService._(); // NEW

  final FirebaseRemoteConfig _remoteConfig;

  String getString(String key) => _remoteConfig.getString(key); // NEW
  bool getBool(String key) => _remoteConfig.getBool(key); // NEW
  int getInt(String key) => _remoteConfig.getInt(key); // NEW
  double getDouble(String key) => _remoteConfig.getDouble(key); // NEW

  // The first step of the initialization process is to set the Config Settings.
  // Fetch time 1 minutest
  Future<void> _setConfigSettings() async => _remoteConfig.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 30),
          minimumFetchInterval: const Duration(seconds: 30),
        ),
      );

  // The second step is to set the defaults.
  Future<void> _setDefaults() async => _remoteConfig.setDefaults(
        const {
          FirebaseRemoteConfigKeys.welcomeMessage:
              'Hey there, this message is coming from local defaults.',
        },
      );

  // The last step is to fetch and activate the config parameters.
  Future<void> fetchAndActivate() async {
    bool updated = await _remoteConfig.fetchAndActivate();

    if (updated) {
      debugPrint('FirebaseRemoteConfigKeys : The config has been updated.');
    } else {
      debugPrint('FirebaseRemoteConfigKeys : The config is not updated..');
    }
  }

  Future<void> initialize() async {
    await _setConfigSettings();
    // await _setDefaults();
    await fetchAndActivate();
  }
}

// It will look like that when we call it outside.
final devicePersonalInfo = FirebaseRemoteConfigService()
    .getBool(FirebaseRemoteConfigKeys.devicePersonalInfo);

final testEnv =
    FirebaseRemoteConfigService().getBool(FirebaseRemoteConfigKeys.testEnv);
    

// final message = FirebaseRemoteConfigService()
//     .getString(FirebaseRemoteConfigKeys.welcomeMessage);

// final testerList = FirebaseRemoteConfigService()
//     .getString(FirebaseRemoteConfigKeys.testerList);
