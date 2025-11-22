import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hi_tech_app/service_locator.dart';

import '../../../common/constants/colors.dart';
import '../../../common/helper/general_helper.dart';
import '../../../gen/strings.g.dart';
import '../../../models/form/time_attendance/get_forms_time_attendance_model.dart';
import '../../../models/form/travel_allowance/get_forms_travel_allowance_model.dart';
import '../../../models/form/travel_allowance/travel_allowance_model.dart';
import '../../../threads/eform/eform_threads.dart';

Future showDialogDelete() {
  return showDialog(
      context: NavigationService.navigatorKey.currentContext!,
      builder: (BuildContext context) {
        return AlertDialog(
            title: Text(
              context.t.doYouHaveToDeleteIt,
              style: TextStyle(fontSize: 14.0),
            ),
            content: Text(
              context.t.doYouHaveToDeleteIt,
              style: TextStyle(fontSize: 14.0),
            ),
            actions: <Widget>[
              TextButton(
                style: TextButton.styleFrom(
                  textStyle: Theme.of(context).textTheme.labelLarge,
                ),
                child: Text(
                  context.t.no,
                  style: const TextStyle(color: mainColor),
                ),
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
              ),
              TextButton(
                style: TextButton.styleFrom(
                  textStyle: Theme.of(context).textTheme.labelLarge,
                ),
                child: Text(
                  context.t.yes,
                  style: const TextStyle(color: mainColor),
                ),
                onPressed: () {
                  // Navigator.of(context).pop();
                  Navigator.of(context).pop(true);
                },
              ),
            ]);
      });
}

Future showDialogKYCEmpty() {
  return showDialog<String>(
      // barrierColor: Colors.white38,
      context: NavigationService.navigatorKey.currentContext!,
      builder: (BuildContext context) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0)),
              width: double.infinity,
              height: 250.0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    context.t.inspection,
                    style: const TextStyle(
                      fontFamily: 'Prompt',
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.none,
                      fontSize: 18.0,
                    ),
                  ),
                  Center(
                    child: Text(
                      context.t.pleaseFillInYourInformationCorrectly,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: 'Prompt',
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.none,
                          fontSize: 18.0,
                          color: Colors.grey),
                    ),
                  ),
                  Center(
                    child: SizedBox(
                      width: 150.0,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ButtonStyle(
                            backgroundColor:
                                const MaterialStatePropertyAll(mainColor),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.0),
                              ),
                            )),
                        child: Text(context.t.close),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      });
}

Future showDialogUserNotFound() {
  return showDialog<String>(
      // barrierColor: Colors.white38,
      context: NavigationService.navigatorKey.currentContext!,
      builder: (BuildContext context) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0)),
              width: double.infinity,
              height: 250.0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    context.t.inspection,
                    style: const TextStyle(
                      fontFamily: 'Prompt',
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.none,
                      fontSize: 18.0,
                    ),
                  ),
                  Center(
                    child: Text(
                      context.t.usernameNotFound,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: 'Prompt',
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.none,
                          fontSize: 18.0,
                          color: Colors.grey),
                    ),
                  ),
                  Center(
                    child: SizedBox(
                      width: 150.0,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ButtonStyle(
                            backgroundColor:
                                const MaterialStatePropertyAll(mainColor),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.0),
                              ),
                            )),
                        child: Text(context.t.close),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      });
}

Future showDialogVerifyNotfound() {
  return showDialog<String>(
      // barrierColor: Colors.white38,
      context: NavigationService.navigatorKey.currentContext!,
      builder: (BuildContext context) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0)),
              width: double.infinity,
              height: 250.0,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Text(
                    context.t.inspection,
                    style: const TextStyle(
                      fontFamily: 'Prompt',
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.none,
                      fontSize: 18.0,
                    ),
                  ),
                  Center(
                    child: Text(
                      context.t.oTPInvalid,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontFamily: 'Prompt',
                          fontWeight: FontWeight.bold,
                          decoration: TextDecoration.none,
                          fontSize: 18.0,
                          color: Colors.grey),
                    ),
                  ),
                  Center(
                    child: SizedBox(
                      width: 150.0,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        style: ButtonStyle(
                            backgroundColor:
                                const MaterialStatePropertyAll(mainColor),
                            shape: MaterialStateProperty.all<
                                RoundedRectangleBorder>(
                              RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(18.0),
                              ),
                            )),
                        child: Text(context.t.close),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        );
      });
}

// * Dialog request e-form
Future showDialogRequestEform({
  required List<ItemGetForm> listRequestFormItems,
  requestId = 0,
  remark = "",
  save = false,
  submit = false,
}) {
  return showDialog<String>(
    context: NavigationService.navigatorKey.currentContext!,
    builder: (BuildContext context) => AlertDialog(
      title: Text(context.t.doYouWantToSaveIt),
      content: Text(context.t.doYouWantToSaveIt),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.pop(context, 'Cancel'),
          child: Text(
            context.t.cancel,
            style: TextStyle(color: mainColor),
          ),
        ),
        TextButton(
          onPressed: () async {
            printLoggerDev(
                "ItemGetForm listRequestFormItems : ${listRequestFormItems}");

            List itemsTemp = [];
            for (var item in listRequestFormItems) {
              printLoggerDev("ItemGetForm item : ${item.toJson()}");
              itemsTemp.add(item.toJson());
            }

            if (requestId == 0) {
              requestId = null;
            }

            // Save request
            if (save) {
              // * Save form attendance
              var params = {
                "requestId": requestId,
                "items": itemsTemp,
                "remark": remark
              };

              printLoggerDev("Save form : ${jsonEncode(params)}");

              // * Save form attendance to api
              await EFormThreads().saveFormTimeAttendace(params: params);
            }

            if (submit) {
              // * Submit params form attendance
              var params = {
                "requestId": requestId,
                "items": itemsTemp,
                "remark": remark
              };

              printLoggerDev("Submit form : ${params}");

              // * Submit form attendance to api
              await EFormThreads().submitFormTimeAttendace(params: params);
            }

            Navigator.pop(context, 'OK');
            // Navigator.of(context).pop();

            // if (res) {}
          },
          child: Text(context.t.confirm, style: TextStyle(color: mainColor)),
        ),
      ],
    ),
  );
}

// * Dialog request e-form
Future showDialogRequestTravelAllowanceEform({
  required List<ItemTravelGetForm> listRequestFormItems,
  requestId = 0,
  remark = "",
  save = false,
  submit = false,
  clicked = false,
}) {
  return showDialog<String>(
    context: NavigationService.navigatorKey.currentContext!,
    builder: (BuildContext context) => AlertDialog(
      title: Text(context.t.doYouWantToSaveIt),
      content: Text(context.t.doYouWantToSaveIt),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.pop(context, 'Cancel'),
          child: Text(
            context.t.cancel,
            style: TextStyle(color: mainColor),
          ),
        ),
        TextButton(
          onPressed: () async {
            await Future.delayed(Duration(milliseconds: 400));
            int clicked = 1;
            printLoggerDev("clicked : ${clicked}");
            printLoggerDev(
                "ItemTravelGetForm listRequestFormItems : ${listRequestFormItems}");

            if (clicked == 1) {
              clicked++;
              printLoggerDev("clicked xxxx : ${clicked}");
              await Future.delayed(Duration(milliseconds: 400));
              List itemsTemp = [];
              for (var item in listRequestFormItems) {
                printLoggerDev("ItemTravelGetForm item : ${item.toJson()}");
                itemsTemp.add(item.toJson());
              }

              if (requestId == 0) {
                requestId = null;
              }

              // Save request
              if (save) {
                // * Save form attendance
                var params = {
                  "requestId": requestId,
                  "items": itemsTemp,
                  "remark": remark
                };

                printLoggerDev("Save form : ${jsonEncode(params)}");

                // * Save form attendance to api
                await EFormThreads().saveFormTravelAllowance(params: params);
              }

              printLoggerDev("submit : $submit");
              if (submit) {
                // * Submit params form attendance
                var params = {
                  "requestId": requestId,
                  "items": itemsTemp,
                  "remark": remark
                };

                printLoggerDev("Submit form : ${params}");

                // * Submit form attendance to api
                await EFormThreads().submitFormTravelAllowance(params: params);

                // Navigator.of(context).pop();
              }

              Navigator.of(context).pop();
            }

            // if (res) {}
          },
          child: Text(context.t.confirm, style: TextStyle(color: mainColor)),
        ),
      ],
    ),
  );
}
