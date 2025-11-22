import 'package:flutter/material.dart';

class EventCardWidget extends StatefulWidget {
  final bool isPast;
  final child;
  const EventCardWidget({
    super.key,
    required this.isPast,
    required this.child,
  });

  @override
  State<EventCardWidget> createState() => _EventCardWidgetState();
}

class _EventCardWidgetState extends State<EventCardWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(5),
      padding: EdgeInsets.all(5),
      decoration: BoxDecoration(
        // color: widget.isPast ? Color(0xffFFAE97) : Color(0xffB8B8B8),
        borderRadius: BorderRadius.circular(8),
      ),
      child: widget.child,
    );
  }
}
