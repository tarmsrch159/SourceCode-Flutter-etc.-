import 'package:flutter/material.dart';

class BaseScreen extends StatefulWidget {
  const BaseScreen(
      {super.key,
      required this.child,
      required this.appBarWidget,
      this.haveAppBar = true,
      this.extendBodyBehindAppBar = true,
      this.resizeToAvoidBottomInset = true});

  final Widget child;
  final bool haveAppBar;
  final dynamic appBarWidget;
  final bool extendBodyBehindAppBar;
  final bool resizeToAvoidBottomInset;

  @override
  State<BaseScreen> createState() => _BaseScreenState();
}

class _BaseScreenState extends State<BaseScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: widget.resizeToAvoidBottomInset,
      extendBodyBehindAppBar: widget.extendBodyBehindAppBar,
      appBar: widget.haveAppBar ? widget.appBarWidget : null,
      body: Stack(
        children: [
          widget.child,
        ],
      ),
    );
  }
}
