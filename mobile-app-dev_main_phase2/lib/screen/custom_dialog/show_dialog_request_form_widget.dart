import 'dart:convert';

import 'package:flutter/material.dart';

import '../../common/constants/colors.dart';
import '../../common/helper/general_helper.dart';
import '../../gen/strings.g.dart';
import '../../models/form/time_attendance/get_forms_time_attendance_model.dart';
import '../../service_locator.dart';
import '../../threads/eform/eform_threads.dart';

class ShowDialogRequestFormWidget {
  bool clickedBool = true;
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
            onPressed: clickedBool
                ? () async {
                    clickedBool = false;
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
                      await EFormThreads()
                          .saveFormTimeAttendace(params: params);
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
                      await EFormThreads()
                          .submitFormTimeAttendace(params: params);
                    }

                    Navigator.pop(context, 'OK');
                    // Navigator.of(context).pop();

                    // if (res) {}
                  }
                : null,
            child: Text(context.t.confirm, style: TextStyle(color: mainColor)),
          ),
        ],
      ),
    );
  }
}
