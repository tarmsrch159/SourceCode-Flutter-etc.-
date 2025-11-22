import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../common/key_pref.dart';
import '../../service_locator.dart';
import 'firebase_options.dart';
import 'message.dart';
import 'message_list.dart';
import 'permissions.dart';
import 'token_monitor.dart';

int id = 0;

const channelNotiId = "hitech";
const channelNotiName = "hitech";
const channelDescription = "hitech";
const serviceTypes = "hitech";

/// Streams are created so that app can respond to notification-related events
/// since the plugin is initialised in the `main` function
final StreamController<ReceivedNotification> didReceiveLocalNotificationStream =
    StreamController<ReceivedNotification>.broadcast();

final StreamController<String?> selectNotificationStream =
    StreamController<String?>.broadcast();

/// Create a [AndroidNotificationChannel] for heads up notifications
// late AndroidNotificationChannel channel;

bool isFlutterLocalNotificationsInitialized = false;

final flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

String? selectedNotificationPayload;

/// A notification action which triggers a url launch event
const String urlLaunchActionId = 'id_1';

/// A notification action which triggers a App navigation event
const String navigationActionId = 'id_3';

/// Defines a iOS/MacOS notification category for text input actions.
const String darwinNotificationCategoryText = 'textCategory';

/// Defines a iOS/MacOS notification category for plain actions.
const String darwinNotificationCategoryPlain = 'plainCategory';

class ReceivedNotification {
  ReceivedNotification({
    required this.id,
    required this.title,
    required this.body,
    required this.payload,
  });

  final int id;
  final String? title;
  final String? body;
  final String? payload;
}

@pragma('vm:entry-point')
void notificationTapBackground(NotificationResponse notificationResponse) {
  // ignore: avoid_print
  print('notification(${notificationResponse.id}) action tapped: '
      '${notificationResponse.actionId} with'
      ' payload: ${notificationResponse.payload}');
  if (notificationResponse.input?.isNotEmpty ?? false) {
    // ignore: avoid_print
    print(
        'notification action tapped with input: ${notificationResponse.input}');
  }
}

/// Background messaging
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  String? dataToStr = setPayload(message);
  Map<dynamic, dynamic>? dataToMap = message.toMap();

  print('Handling a background payload :: ${dataToStr}');

  // Added payload to stream
  selectNotificationStream.add(dataToStr);
  // Stream data payload
  selectNotificationStream.stream.listen((String? payload) async {
    print(
        'Got a message whilst in the background selectNotificationStream payload :: ${payload}');
  });
}

/// Foreground messaging
Future<void> _firebaseMessagingListenerMessage() async {
  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    Map<dynamic, dynamic>? dataToMap = message.toMap();
    print('Got a message whilst in the foreground data :: ${dataToMap}');
  });
}

/// Opened app messaging
Future<void> _firebaseMessagingOpenedAppListenerMessage() async {
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
    Map<dynamic, dynamic>? dataToMap = message.toMap();
    String? data = setPayload(message);
    print('Got a message whilst in the onMessageOpenedApp data :: ${data}');
    print(
        'Got a message whilst in the onMessageOpenedApp dataToMap :: ${dataToMap}');
  });
}

Future<void> runFlutterNotifications() async {
  await Permission.notification.isDenied.then((value) {
    if (value) {
      Permission.notification.request();
    }
  });
  var channel_noti_name = "hitech";
  await _requestPermissions();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;

  // Setup show notification
  await _setupNotification();

  // Receive locolnotification
  _configureDidReceiveLocalNotificationSubject();

  // Select notification
  _configureSelectNotificationSubject();

  // Set the background messaging handler early on, as a named top-level function
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  // Set the foreground messaging
  await _firebaseMessagingListenerMessage();

  // Set the opened app messaging
  await _firebaseMessagingOpenedAppListenerMessage();

  String? fcmToken = "";
  bool? onSubscribeToTopic = true;

  await Future.delayed(Duration(seconds: 3));

  // Obtain shared preferences.
  final SharedPreferences prefs = await SharedPreferences.getInstance();

  // Try reading data from the 'keyToken' key. If it doesn't exist, returns null.
  final String? keyToken = await prefs.getString(fcmTokenPref);

  if (keyToken == "" || keyToken == null) {
    if (Platform.isIOS) {
      String? apnsToken = await FirebaseMessaging.instance.getAPNSToken();
      print('FlutterFire Messaging apnsToken : ${apnsToken}');
      if (apnsToken != null) {
        await FirebaseMessaging.instance.subscribeToTopic('topicDev');
        fcmToken = apnsToken;
      } else {
        await Future<void>.delayed(
          const Duration(
            seconds: 3,
          ),
        );
        apnsToken = await FirebaseMessaging.instance.getAPNSToken();
        if (apnsToken != null) {
          fcmToken = apnsToken;
        } else {
          fcmToken = await FirebaseMessaging.instance.getToken();
          print('FlutterFire Messaging fcmToken else apnsToken : ${fcmToken}');
        }
      }
      print('fcm token apnsToken : ${apnsToken}');
    } else {
      fcmToken = await FirebaseMessaging.instance.getToken();
    }

    print('FlutterFire Messaging fcmToken: $fcmToken');

    // Save an String value to 'action' key.
    await prefs.setString(fcmTokenPref, '$fcmToken');

    print('fcm token : $fcmToken');
    try {
      // subscribe to topic for test
      await FirebaseMessaging.instance.subscribeToTopic('topicDev');
    } catch (e) {
      print('FlutterFire Messaging fcmToken e : ${e}');
    }
  }

  print('fcm token : prefs $fcmTokenPref : $keyToken');

  /**
   * เพิ่มข้อมูลผู้ใช้งานให้ฝั่งหลังบ้าน notification.ssup.co.th
   * - ถ้ามีรายการแล้ว token ไม่ตรงกันจะทำการอัพเดต
   * - ถ้าไม่มีมีรายการจะทำการเพิ่มรายการใหม่เข้าไป
   */
  // await addUserInfoFcm();

  /**
   *  add subscribe to api
  */
  // await addSubscribeTopics();

  /**
   *  load topic from api and subscribe
  */
  // await subscribeTopicsApi();
}

Future<void> restartFirebase() async {
  /**
   * Restart firebase.
   * -- * * . . .
   * -- * * . . .
   * -- * * . . .
   */
  await runFlutterNotifications();
}

Future<void> _setupNotification() async {
  final NotificationAppLaunchDetails? notificationAppLaunchDetails =
      await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

  // if (notificationAppLaunchDetails?.didNotificationLaunchApp ?? false) {
  selectedNotificationPayload =
      notificationAppLaunchDetails!.notificationResponse?.payload;
  // }

  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  final List<DarwinNotificationCategory> darwinNotificationCategories =
      <DarwinNotificationCategory>[
    DarwinNotificationCategory(
      darwinNotificationCategoryText,
      actions: <DarwinNotificationAction>[
        DarwinNotificationAction.text(
          'text_1',
          'Action 1',
          buttonTitle: 'Send',
          placeholder: 'Placeholder',
        ),
      ],
    ),
    // DarwinNotificationCategory(
    //   darwinNotificationCategoryPlain,
    //   actions: <DarwinNotificationAction>[
    //     DarwinNotificationAction.plain('id_1', 'Action 1'),
    //     DarwinNotificationAction.plain(
    //       'id_2',
    //       'Action 2 (destructive)',
    //       options: <DarwinNotificationActionOption>{
    //         DarwinNotificationActionOption.destructive,
    //       },
    //     ),
    //     DarwinNotificationAction.plain(
    //       navigationActionId,
    //       'Action 3 (foreground)',
    //       options: <DarwinNotificationActionOption>{
    //         DarwinNotificationActionOption.foreground,
    //       },
    //     ),
    //     DarwinNotificationAction.plain(
    //       'id_4',
    //       'Action 4 (auth required)',
    //       options: <DarwinNotificationActionOption>{
    //         DarwinNotificationActionOption.authenticationRequired,
    //       },
    //     ),
    //   ],
    //   options: <DarwinNotificationCategoryOption>{
    //     DarwinNotificationCategoryOption.hiddenPreviewShowTitle,
    //   },
    // )
  ];

  /// Note: permissions aren't requested here just to demonstrate that can be
  /// done later
  final DarwinInitializationSettings initializationSettingsDarwin =
      DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
    onDidReceiveLocalNotification:
        (int id, String? title, String? body, String? payload) async {
      didReceiveLocalNotificationStream.add(
        ReceivedNotification(
          id: id,
          title: title,
          body: body,
          payload: payload,
        ),
      );
    },
    notificationCategories: darwinNotificationCategories,
  );

  final InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
    iOS: initializationSettingsDarwin,
  );

  await flutterLocalNotificationsPlugin.initialize(
    initializationSettings,
    onDidReceiveNotificationResponse:
        (NotificationResponse notificationResponse) {
      switch (notificationResponse.notificationResponseType) {
        case NotificationResponseType.selectedNotification:
          selectNotificationStream.add(notificationResponse.payload);
          break;
        case NotificationResponseType.selectedNotificationAction:
          if (notificationResponse.actionId == navigationActionId) {
            selectNotificationStream.add(notificationResponse.payload);
          }
          break;
      }
    },
    onDidReceiveBackgroundNotificationResponse: notificationTapBackground,
  );
}

/// Create a [AndroidNotificationChannel] for heads up notifications
late AndroidNotificationChannel channel;

Future<void> _requestPermissions() async {
  if (Platform.isIOS || Platform.isMacOS) {
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
    // await flutterLocalNotificationsPlugin
    //     .resolvePlatformSpecificImplementation<
    //         MacOSFlutterLocalNotificationsPlugin>()
    //     ?.requestPermissions(
    //       alert: true,
    //       badge: true,
    //       sound: true,
    //     );
  } else if (Platform.isAndroid) {
    channel = const AndroidNotificationChannel(
      'high_importance_channel', // id
      'High Importance Notifications', // title
      description:
          'This channel is used for important notifications.', // description
      importance: Importance.high,
    );

    final AndroidFlutterLocalNotificationsPlugin? androidImplementation =
        flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>();
    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(channel);
  }
}

void _configureDidReceiveLocalNotificationSubject() {
  didReceiveLocalNotificationStream.stream
      .listen((ReceivedNotification receivedNotification) async {
    await showDialog(
      context: NavigationService.navigatorKey.currentContext!,
      builder: (BuildContext context) => CupertinoAlertDialog(
        title: receivedNotification.title != null
            ? Text(receivedNotification.title!)
            : null,
        content: receivedNotification.body != null
            ? Text(receivedNotification.body!)
            : null,
        actions: <Widget>[
          CupertinoDialogAction(
            isDefaultAction: true,
            onPressed: () async {
              selectNotificationStream.stream.listen((String? payload) async {
                // NotificationEvents.events
                //     .broadcast(NotificationEventsArgs(payload!));
              });
            },
            child: const Text('Ok'),
          )
        ],
      ),
    );
  });
}

void _configureSelectNotificationSubject() {
  selectNotificationStream.stream.listen((String? payload) async {});
}

Future<void> _showNotificationWithActions(RemoteMessage message) async {
  int? hashCode;
  String? title;
  String? body;

  RemoteNotification? notification = message.notification;
  String? payload = setPayload(message);

  hashCode = notification.hashCode;
  title = notification!.title;
  body = notification.body;

  // title = message.data["title"];
  // body = message.data["body"];
  // notification.click_action;

  const AndroidNotificationDetails androidNotificationDetails =
      AndroidNotificationDetails(
    channelNotiId,
    channelNotiName,
    channelShowBadge: true,
    channelDescription: channelDescription,
    importance: Importance.max,
    priority: Priority.high,
    ticker: 'ticker',
    actions: <AndroidNotificationAction>[
      // AndroidNotificationAction(
      //   urlLaunchActionId,
      //   'Action 1',
      //   icon: DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      //   contextual: true,
      // ),
      // AndroidNotificationAction(
      //   'id_2',
      //   'Action 2',
      //   titleColor: Color.fromARGB(255, 255, 0, 0),
      //   icon: DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      // ),
      // AndroidNotificationAction(
      //   navigationActionId,
      //   'Action 3',
      //   icon: DrawableResourceAndroidBitmap('@mipmap/ic_launcher'),
      //   showsUserInterface: true,
      //   // By default, Android plugin will dismiss the notification when the
      //   // user tapped on a action (this mimics the behavior on iOS).
      //   cancelNotification: false,
      // ),
    ],
  );

  const DarwinNotificationDetails iosNotificationDetails =
      DarwinNotificationDetails(
    categoryIdentifier: darwinNotificationCategoryPlain,
  );

  const NotificationDetails notificationDetails = NotificationDetails(
    android: androidNotificationDetails,
    iOS: iosNotificationDetails,
  );

  // If `onMessage` is triggered with a notification, construct our own
  // local notification to show to users using the created channel.
  // if (notification != null && android != null) {
  await flutterLocalNotificationsPlugin.show(
    message.hashCode,
    '${title}',
    '${body}',
    notificationDetails,
    payload: '${payload}',
  );
  // }
}

String setPayload(RemoteMessage message) {
  RemoteNotification? notification = message.notification;
  Map<dynamic, dynamic> list_noti = message.toMap();
  String? payload = jsonEncode(list_noti);

  print("_showNotificationWithActions payload: ${payload}");

  return payload;
}
