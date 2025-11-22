import 'package:flutter/material.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/screen/widget/approve_confirm/pin_code_approve_widget.dart';

import '../../../gen/strings.g.dart';
import 'signature_pad_approve_widget.dart';

class ModalApproveConfirmWidget extends StatefulWidget {
  const ModalApproveConfirmWidget({super.key});

  @override
  State<ModalApproveConfirmWidget> createState() =>
      _ModalApproveConfirmWidgetState();
}

class _ModalApproveConfirmWidgetState extends State<ModalApproveConfirmWidget> {
  bool signaturePad = false;
  @override
  Widget build(BuildContext context) {
    return FractionallySizedBox(
      heightFactor: 0.7,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(vertical: 20.0),
          color: Colors.white,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // * Title pincode & signsture
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // PIN Code || Signature
                  Row(
                    children: [
                      // * PIN Code
                      TextButton(
                        style: TextButton.styleFrom(),
                        onPressed: () {
                          setState(() {
                            signaturePad = false;
                          });
                        },
                        child: Text(
                          context.t.pINCode,
                          style: TextStyle(
                              color: !signaturePad
                                  ? mainColor
                                  : Colors.grey.shade400),
                        ),
                      ),
                      Text("|"),

                      // * Signature
                      TextButton(
                        style: TextButton.styleFrom(),
                        onPressed: () {
                          setState(() {
                            signaturePad = true;
                          });
                        },
                        child: Text(
                          "Signature",
                          style: TextStyle(
                              color: signaturePad
                                  ? mainColor
                                  : Colors.grey.shade400),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              // * PIN Code Approve
              Expanded(
                child: SizedBox(
                  child: signaturePad == false
                      ? PinCodeApproveWidget()
                      : SignaturePadApproveWidget(),
                ),
                // child: SingleChildScrollView(
                //   child: Column(
                //     mainAxisAlignment: MainAxisAlignment.start,
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     children: [
                //       Text("data"),
                //       Text("data"),
                //       // PinCodeApproveWidget(),
                //     ],
                //   ),
                // ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
