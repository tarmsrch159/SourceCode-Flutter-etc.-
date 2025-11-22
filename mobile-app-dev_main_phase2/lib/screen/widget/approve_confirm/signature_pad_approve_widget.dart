import 'dart:ui' as ui;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:syncfusion_flutter_signaturepad/signaturepad.dart';

import '../../../common/constants/colors.dart';
import '../../../gen/strings.g.dart';

class SignaturePadApproveWidget extends StatefulWidget {
  const SignaturePadApproveWidget({super.key});

  @override
  State<SignaturePadApproveWidget> createState() =>
      _SignaturePadApproveWidgetState();
}

class _SignaturePadApproveWidgetState extends State<SignaturePadApproveWidget> {
  final GlobalKey<SfSignaturePadState> signatureGlobalKey = GlobalKey();

  @override
  void initState() {
    super.initState();
  }

  void _handleClearButtonPressed() {
    signatureGlobalKey.currentState!.clear();
  }

  void _handleSaveButtonPressed() async {
    final data =
        await signatureGlobalKey.currentState!.toImage(pixelRatio: 3.0);
    final bytes = await data.toByteData(format: ui.ImageByteFormat.png);
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (BuildContext context) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(
              child: Container(
                color: Colors.grey[300],
                child: Image.memory(bytes!.buffer.asUint8List()),
              ),
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 400.0,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Center(
                  child: Text(
                    context.t.approval,
                    style: TextStyle(color: Colors.red),
                  ),
                ),

                // Signature pad
                Text(context.t.writeSignatureToConfirm),

                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey),
                    ),
                    child: Stack(
                      children: [
                        SfSignaturePad(
                            key: signatureGlobalKey,
                            backgroundColor: Colors.white,
                            strokeColor: Colors.black,
                            minimumStrokeWidth: 1.0,
                            maximumStrokeWidth: 4.0),
                        Align(
                          alignment: Alignment.topRight,
                          child: Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 4.0),
                            child: IconButton(
                              onPressed: () {
                                // * Clear signature
                                _handleClearButtonPressed();
                              },
                              icon: Icon(
                                FontAwesomeIcons.eraser,
                                color: mainColor,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),

                // * Text Recommend
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 10.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Recommend"),
                      Text(
                          "Lorem Ipsum is simply dummy text of the printing and typesetting industry. Lorem Ipsum has been the industry's standard dummy text ever since the 1500s, when an unknown printer took a galley of type and scrambled it to make a type specimen book. It has survived not only five centuries, but also the leap into electronic typesetting, remaining essentially unchanged."),
                    ],
                  ),
                ),

                SizedBox(height: 10),
                Row(children: <Widget>[
                  TextButton(
                    child: Text('ToImage'),
                    onPressed: _handleSaveButtonPressed,
                  ),
                  TextButton(
                    child: Text('Clear'),
                    onPressed: _handleClearButtonPressed,
                  )
                ], mainAxisAlignment: MainAxisAlignment.spaceEvenly)
              ],
            ),
          ),
        ),

        // * Button
        // Button
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            margin: EdgeInsets.only(bottom: 10),
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                // print('submit checkvalue : ${checkvalue}');
                // * Hide keyboard
                FocusManager.instance.primaryFocus?.unfocus();

                // * Area create work detail and floating button
                Future.delayed(Duration(milliseconds: 800), () {
                  // setState(() {
                  //   isCreateWorkDetail = false;
                  //   floatingActionButtonShow = true;
                  // });
                });
              },
              style: ButtonStyle(
                  backgroundColor: MaterialStateProperty.all(
                    mainColor,
                  ),
                  shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                    RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0)),
                  )),
              child: Text(context.t.confirm),
            ),
          ),
        )
      ],
    );
  }
}
