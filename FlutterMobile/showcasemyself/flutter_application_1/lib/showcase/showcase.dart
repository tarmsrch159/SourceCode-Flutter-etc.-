import 'package:flutter/material.dart';

class ShowcaseClipper extends CustomClipper<Path> {
  final Offset offset;
  final double width;
  final double height;

  ShowcaseClipper(
      {required this.offset, required this.width, required this.height});

  @override
  Path getClip(Size size) {
    final path = Path();
    path.addRect(Rect.fromLTWH(offset.dx, offset.dy, width, height));
    path.addRect(Offset.zero & size);
    return path;
  }

  @override
  bool shouldReclip(ShowcaseClipper oldClipper) {
    return oldClipper.offset != offset ||
        oldClipper.width != width ||
        oldClipper.height != height;
  }
}

class ShowcaseView extends StatefulWidget {
  final Widget child;
  final Offset offset;
  final double width;
  final double height;

  ShowcaseView(
      {required this.child,
      required this.offset,
      required this.width,
      required this.height});

  @override
  _ShowcaseViewState createState() => _ShowcaseViewState();
}

class _ShowcaseViewState extends State<ShowcaseView> {
  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ShowcaseClipper(
          offset: widget.offset, width: widget.width, height: widget.height),
      child: widget.child,
    );
  }
}

Position getOffsetAndSize(BuildContext context) {
  final RenderBox renderBox = context.findRenderObject() as RenderBox;
  final topLeft = renderBox.localToGlobal(Offset.zero);
  final height = renderBox.size.height;
  final width = renderBox.size.width;
  return Position(
    offset: Offset(topLeft.dx, topLeft.dy), // Provide the offset argument
    height: height,
    width: width,
  );
}

class Position {
  final Offset offset;
  final double height;
  final double width;

  Position({required this.offset, required this.height, required this.width});
}
