import 'package:event/event.dart';

import '../model/tabbar_events_args.dart';

class TabbarEvents {
  static Event<TabbarEventsArgs> events = Event<TabbarEventsArgs>();

  void broadcast(int selectedIndex) {
    events.broadcast(TabbarEventsArgs(selectedIndex));
  }
}
