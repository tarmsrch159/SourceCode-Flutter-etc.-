import 'dart:async';

import 'package:event/event.dart';

import '../model/notification_events_args.dart';

class NotificationEvents {
  static StreamController streamController = StreamController();
  static Event<NotificationEventsArgs> events = Event<NotificationEventsArgs>();

  void broadcast(String payload) {
    /// pair stream and events is go together...
    events.subscribeStream(streamController.sink);
    events.broadcast(NotificationEventsArgs(payload));
  }
}
