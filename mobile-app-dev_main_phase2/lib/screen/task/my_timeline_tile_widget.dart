import 'package:flutter/material.dart';
import 'package:hi_tech_app/screen/task/event_card_widget.dart';
import 'package:timeline_tile/timeline_tile.dart';

class MyTimeLineTileWidget extends StatefulWidget {
  final bool isFirst;
  final bool isLast;
  final bool isPast;
  final eventCard;
  const MyTimeLineTileWidget(
      {super.key,
      required this.isFirst,
      required this.isLast,
      required this.isPast,
      required this.eventCard});

  @override
  State<MyTimeLineTileWidget> createState() => _MyTimeLineTileWidgetState();
}

class _MyTimeLineTileWidgetState extends State<MyTimeLineTileWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // gap between events
      height: 100,
      child: TimelineTile(
        isFirst: widget.isFirst,
        isLast: widget.isLast,
        // decorate the lines
        beforeLineStyle: LineStyle(
          color: widget.isPast ? Color(0xffFFAE97) : Color(0xffB8B8B8),
        ),
        // decorate the icon
        indicatorStyle: IndicatorStyle(
          width: 20,
          color: widget.isPast ? Color(0xffFFAE97) : Color(0xffB8B8B8),
          iconStyle: IconStyle(
            iconData: Icons.description_outlined,
            color: widget.isPast ? Colors.white : Colors.white,
          ),
        ),
        // event card
        endChild: EventCardWidget(
          isPast: widget.isPast,
          child: widget.eventCard,
        ),
      ),
    );
  }
}
