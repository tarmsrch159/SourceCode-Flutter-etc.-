import 'package:flutter/material.dart';

class ZoomScale extends StatefulWidget {
  const ZoomScale({super.key});

  @override
  State<ZoomScale> createState() => _ZoomScaleState();
}

class _ZoomScaleState extends State<ZoomScale> {
  double _scale = 1.0;

  void _handleTap() {
    setState(() {
      _scale = _scale == 1.0 ? 1.5 : 1.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: _handleTap,
      child: Icon(Icons.zoom_in),
      mini: true,
    );
  }
}
