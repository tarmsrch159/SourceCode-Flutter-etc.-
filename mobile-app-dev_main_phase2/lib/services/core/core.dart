import 'dart:ui';

import 'package:hi_tech_app/service_locator.dart';

import '../../gen/strings.g.dart';
import '../../models/error/api/error_code_500_model.dart';
import '../../screen/widget/tools/show_snack_bar_widget.dart';

void showError500(body) {
  // ErrorCode500ApiModel error = ErrorCode500ApiModel.fromRawJson(body);
  showSnackBarErrorWidget(body['code'], body['message']);
}

void showError401() {
  showSnackBarWidget("Refresh token");
}

void showErrorUpload413() {
  // ErrorCode500ApiModel error = ErrorCode500ApiModel.fromRawJson(body);
  // showSnackBarErrorWidget("ขนาดไฟล์ใหญ่เกินไป", body['message']);
  showSnackBarWidget(
      NavigationService.navigatorKey.currentContext!.t.theFileSizeIsTooLarge,
      color: Color(0xffFF0000));
}

void showDialogCustom(text) {
  showSnackBarWidget(text, color: Color(0xff4CAF50));
}

void showDialogNotApproveCustom(text) {
  showSnackBarWidget(text, color: Color(0xffFF0000));
}
