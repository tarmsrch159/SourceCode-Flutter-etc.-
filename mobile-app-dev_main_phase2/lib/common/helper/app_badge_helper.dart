import 'package:flutter/services.dart';
import 'package:flutter_app_badger/flutter_app_badger.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/common/key_pref.dart';

import '../../cubit/notification/cubit/nofication_list_cubit.dart';
import '../../service_locator.dart';
import '../../services/tools/fetch_eform_api_cubit.dart';
import '../tools/prefs_tools.dart';

Future<void> initPlatformUPdateBadgeState() async {
  String appBadgeSupported;
  try {
    var accessToken = prefsGetString(accessTokenPref);

    NoficationListCubit _NoficationListCubit =
        BlocProvider.of<NoficationListCubit>(
            NavigationService.navigatorKey.currentContext!,
            listen: false);

    // * first load notification
    await fetchNotificationListCubit(firstLoad: true);

    bool res = await FlutterAppBadger.isAppBadgeSupported();
    if (res) {
      appBadgeSupported = 'Supported';

      printLoggerDev(
          "appBadgeSupported : $appBadgeSupported update badge totalRecord ${_NoficationListCubit.totalRecord}");
      // Update app badger
      FlutterAppBadger.updateBadgeCount(_NoficationListCubit.amountDontRead);
    } else {
      appBadgeSupported = 'Not supported';
    }
  } on PlatformException {
    appBadgeSupported = 'Failed to get badge support.';
  }

  printLoggerDev("appBadgeSupported : $appBadgeSupported");
}
