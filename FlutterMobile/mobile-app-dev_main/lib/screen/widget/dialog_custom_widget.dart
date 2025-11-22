import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

import '../../common/constants/colors.dart';

class DialogCustomWidget extends StatefulWidget {
  final bool isDialog;
  const DialogCustomWidget({super.key, this.isDialog = false});

  @override
  State<DialogCustomWidget> createState() => _DialogCustomWidgetState();
}

class _DialogCustomWidgetState extends State<DialogCustomWidget> {
  bool _isDialog = true;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('widget.isDialog : ${widget.isDialog}');
    // setState(() {
    //   _isDialog = widget.isDialog;
    // });
  }

  Widget _dateWidget(txt, Color colorCalendar, Color colorText) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Icon(FontAwesomeIcons.calendar, color: colorCalendar),
        SizedBox(width: 5),
        Text(txt,
            style: TextStyle(
                color: colorText, fontSize: 10.0, fontFamily: 'Prompt'))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return _isDialog
        ? Container(
            color: Colors.black.withOpacity(.5),
            height: double.infinity,
            child: Center(
              child: Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 10),
                height: 400,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30)),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(15),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          IconButton(
                            onPressed: () {
                              setState(() {
                                _isDialog = false;
                              });
                              // Navigator.pop(context);
                            },
                            icon: Icon(Icons.close),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: ListView.builder(
                          padding: const EdgeInsets.all(8),
                          itemCount: 4,
                          itemBuilder: (BuildContext context, int index) {
                            return Container(
                              height: 200,
                              child: Column(
                                children: [
                                  /// Date period
                                  Row(
                                    children: [
                                      _dateWidget('23/09/2022', mainColor,
                                          Colors.black),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10.0),
                                        child: Text(
                                          'ถึง',
                                          style: TextStyle(
                                              fontFamily: 'Prompt',
                                              fontSize: 10),
                                        ),
                                      ),
                                      _dateWidget('24/09/2022', mainColor,
                                          Colors.black),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }),
                    ),
                  ],
                ),
              ),
            ),
          )
        : SizedBox();
  }
}
