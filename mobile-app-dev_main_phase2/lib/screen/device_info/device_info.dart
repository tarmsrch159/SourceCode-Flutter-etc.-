import 'package:flutter/material.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';

import '../../common/key_pref.dart';
import '../../common/tools/prefs_tools.dart';
import '../../services/firebase/firebase_remote_config_service.dart';

class DeviceInfo extends StatefulWidget {
  const DeviceInfo({super.key});

  @override
  State<DeviceInfo> createState() => _DeviceInfoState();
}

class _DeviceInfoState extends State<DeviceInfo> {
  bool _pinned = true;
  bool _snap = false;
  bool _floating = false;

  List<Widget> listWidget = [];

  String accessToken = "";
  String refreshToken = "";
  String fcmToken = "";

  final remoteConfig = FirebaseRemoteConfigService();
  bool devicePersonalInfoConfig = false;
  bool testEnvConfig = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Future.delayed(Duration.zero, () async {
      await getToken();

      setState(() {
        listWidget.add(accessTokenBoxWidget(0));
        listWidget.add(refreshTokenBoxWidget(1));
        listWidget.add(fcmTokenBoxWidget(2));
      });
    });

    devicePersonalInfoConfig = devicePersonalInfo;
    testEnvConfig = testEnv;

    printLoggerDev("devicePersonalInfoConfig : $devicePersonalInfoConfig");
    printLoggerDev("testEnvConfig : $testEnvConfig");
  }

  Future<void> getToken() async {
    var accessTokenX = await prefsGetString(accessTokenPref);
    var refreshTokenX = await prefsGetString(refreshTokenPref);
    printLoggerDev("accessTokenX : $accessTokenX");

    var fcmTokenX = await prefsGetString(fcmTokenPref);
    setState(() {
      accessToken = accessTokenX;
      refreshToken = refreshTokenX;
      fcmToken = fcmTokenX;
    });
  }

  Widget accessTokenBoxWidget(index) {
    return Container(
      color: index.isOdd ? Colors.white : Colors.black12,
      height: 260.0,
      padding: EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'access token',
            textScaler: const TextScaler.linear(1),
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SelectableText(
            accessToken,
            cursorColor: Colors.red,
            showCursor: true,
            toolbarOptions: ToolbarOptions(
                copy: true, selectAll: true, cut: false, paste: false),
          )
        ],
      ),
    );
  }

  Widget refreshTokenBoxWidget(index) {
    return Container(
      color: index.isOdd ? Colors.white : Colors.black12,
      height: 260.0,
      padding: EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'refresh token',
            textScaler: const TextScaler.linear(1),
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SelectableText(
            refreshToken,
            cursorColor: Colors.red,
            showCursor: true,
            toolbarOptions: ToolbarOptions(
                copy: true, selectAll: true, cut: false, paste: false),
          )
        ],
      ),
    );
  }

  Widget fcmTokenBoxWidget(index) {
    return Container(
      color: index.isOdd ? Colors.white : Colors.black12,
      height: 260.0,
      padding: EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'FCM token',
            textScaler: const TextScaler.linear(1),
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          SelectableText(
            fcmToken,
            cursorColor: Colors.red,
            showCursor: true,
            toolbarOptions: ToolbarOptions(
                copy: true, selectAll: true, cut: false, paste: false),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            pinned: _pinned,
            snap: _snap,
            floating: _floating,
            expandedHeight: 160.0,
            flexibleSpace: const FlexibleSpaceBar(
              title: Text('Device Info'),
              background: FlutterLogo(),
            ),
          ),
          const SliverToBoxAdapter(
            child: SizedBox(
              height: 20,
              child: Center(
                child: Text('Device Info'),
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index) {
                return listWidget[index];
              },
              childCount: listWidget.length,
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: OverflowBar(
            overflowAlignment: OverflowBarAlignment.center,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Text('pinned'),
                  Switch(
                    onChanged: (bool val) {
                      setState(() {
                        _pinned = val;
                      });
                    },
                    value: _pinned,
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Text('snap'),
                  Switch(
                    onChanged: (bool val) {
                      setState(() {
                        _snap = val;
                        // Snapping only applies when the app bar is floating.
                        _floating = _floating || _snap;
                      });
                    },
                    value: _snap,
                  ),
                ],
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Text('floating'),
                  Switch(
                    onChanged: (bool val) {
                      setState(() {
                        _floating = val;
                        _snap = _snap && _floating;
                      });
                    },
                    value: _floating,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
