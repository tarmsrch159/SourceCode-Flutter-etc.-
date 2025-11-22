import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/common/tools/hive_tools.dart';
import 'package:hi_tech_app/screen/kyc/kyc_screen.dart';
import 'package:hi_tech_app/service_locator.dart';
import 'package:hi_tech_app/services/api/eworkflow/eworkflow_services.dart';
import 'package:hi_tech_app/threads/eworkflow/eworkflow_threads.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../gen/strings.g.dart';
import '../../../../../screen/custom_dialog/show_dialog_slidable/show_dialog.dart';
import '../../../../../screen/login_screen.dart';
import '../../../../../screen/widget/tools/show_snack_bar_widget.dart';
import '../../../../../services/core/core.dart';

class ApiProvider {
  // Test.
  static const String url = 'https://api.hotfix.pmds.hitech.uniga.app/api/v1';

  // Prod.
  // static const String url = 'https://api-pmds.hi-group.com/api/v1';

  static String makeUrl(final String extendPath) {
    return "$url$extendPath";
  }

  var responsibly = {"done": {}, "error": {}};

  /// fetch Get JSON
  static Future<dynamic> fetchGetJson(
      {required String url, required Map<String, dynamic> headers}) async {
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json', ...headers},
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        printLoggerDev("response headers : ${response.headers}");
        final jsonResponse = jsonDecode(response.body);
        return jsonResponse;
      } else {
        if (response.statusCode == 401) {
          // showError401();
          EWorkFlowThreads().refreshTokenThreads();
          printLoggerDev(
              "xxxxxxxxx response ->${response.statusCode} ${response.body}");
          if (response.body.isEmpty) {
            printLoggerDev("xxxxxxxxx OK ->");
            // Obtain shared preferences.
            final SharedPreferences prefs =
                await SharedPreferences.getInstance();
            // Save an String value to 'langSelected' key.

            // Remove all pref
            await prefs.clear();
            // Remove pincode in hive
            HiveTools().removePincode();

            // KYC Screen
            Navigator.of(NavigationService.navigatorKey.currentContext!,
                    rootNavigator: true)
                .pushAndRemoveUntil(
              MaterialPageRoute(
                builder: (BuildContext context) {
                  return const KYCScreen();
                },
              ),
              (_) => false,
            );

            // Login screen
            // Navigator.of(NavigationService.navigatorKey.currentContext!,
            //         rootNavigator: true)
            //     .pushAndRemoveUntil(
            //   MaterialPageRoute(
            //     builder: (BuildContext context) {
            //       return const LoginScreen();
            //     },
            //   ),
            //   (_) => false,
            // );
          }
          final jsonResponse = jsonDecode(response.body);

          printLoggerDev("xxxxxxxxx -> ${jsonResponse}");
          return jsonResponse;
        }
        if (response.statusCode == 500) {
          var jsonResponse = jsonDecode(response.body);

          if (url.contains('refresh-token')) {
            printLoggerDev("Close token");
          }
          // showError500(jsonResponse);
        }
        throw Exception('Error GET in ${response.statusCode}.');
      }
    } on Exception catch (err) {
      print('Error api GET : ${err.toString()} $url');
      rethrow;
    } finally {
      /// Stop Return
    }
  }

  /// with x-www-urlencoded
  static Future<dynamic> fetchPostUrlencoded(
      {required Map<String, dynamic> params,
      required String url,
      required Map<String, String> headers}) async {
    try {
      var response = await http.post(Uri.parse(url), body: params);
      if (response.statusCode == 200 || response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);

        return jsonResponse;
      } else {
        if (response.statusCode == 401) {
          // showError401();
          EWorkFlowThreads().refreshTokenThreads();
        }
        if (response.statusCode == 500) {
          var jsonResponse = jsonDecode(response.body);
          // showError500(jsonResponse);
        }
        throw Exception('Error x-www-urlencoded in ${response.statusCode}.');
      }
    } on Exception catch (err) {
      // print('Api Error : POST : ${err.toString()} $url');
      print('Api Error x-www-urlencoded in $params ${err.toString()}');
      // return null;
      rethrow;
    } finally {
      /// Stop Return
    }
  }

  /// with json
  static Future<dynamic> fetchPostLoginJson(
      {required Map<String, dynamic> params,
      required String url,
      required Map<String, String> headers}) async {
    try {
      var response = await http.post(Uri.parse(url),
          headers: {'Content-Type': 'application/json', ...headers},
          body: jsonEncode(params));

      print('Api Json statusCode : ${response.statusCode}');
      if (response.statusCode == 200 || response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);
        return jsonResponse;
      } else {
        // Refresh token
        if (response.statusCode == 401) {
          // showError401();
          EWorkFlowThreads().refreshTokenThreads();
        }
        if (response.statusCode == 500) {
          var jsonResponse = json.decode(utf8.decode(response.bodyBytes));

          print(
              'Api Error : POST Login Json statusCode : ${response.statusCode} :: ${jsonResponse}');
          showError500(jsonResponse);
        }
        return response.statusCode;
        // throw Exception('Error POST Json in ${response.statusCode}.');
      }
    } catch (err) {
      print('Api Error : POST Login Json catch: ${err.toString()} $url');
      print('Api Error : POST Login Json catch : $params');
      // return null;
    } finally {
      /// Stop Return
    }
  }

  /// with json
  static Future<dynamic> fetchPostJson(
      {required Map<String, dynamic> params,
      required String url,
      required Map<String, String> headers}) async {
    try {
      var response = await http
          .post(Uri.parse(url),
              headers: {'Content-Type': 'application/json', ...headers},
              body: jsonEncode(params))
          .timeout(
        const Duration(minutes: 4),
        onTimeout: () {
          // Time has run out, do what you wanted to do.
          return http.Response(
              'Error', 408); // Request Timeout response status code
        },
      );

      // print('Api Json response ${Uri.parse(url)} : ${response.body}');
      // print('Api Json statusCode : ${response.statusCode}');
      if (response.statusCode == 200 || response.statusCode == 201) {
        var jsonResponse = jsonDecode(response.body);
        return jsonResponse;
      } else {
        // Refresh token
        if (response.statusCode == 401) {
          // showError401();
          // EWorkFlowThreads().refreshTokenThreads();

          showSnackBarWidget(NavigationService
              .navigatorKey.currentContext!.t.usernameNotFound);

          final SharedPreferences prefs = await SharedPreferences.getInstance();
          // Save an String value to 'langSelected' key.

          // Remove all pref
          await prefs.clear();
          // Remove pincode in hive
          HiveTools().removePincode();

          // KYC Screen
          Navigator.of(NavigationService.navigatorKey.currentContext!,
                  rootNavigator: true)
              .pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (BuildContext context) {
                return const KYCScreen();
              },
            ),
            (_) => false,
          );
          return {};
        }
        if (response.statusCode == 500) {
          var jsonResponse = json.decode(utf8.decode(response.bodyBytes));

          print(
              'Api Error : POST Json statusCode : ${response.statusCode} :: ${jsonResponse}');
          // showError500(jsonResponse);
          if (url.contains("mobile/kyc")) {
            print('Api Error : POST Json statusCode > $url');
            await showDialogUserNotFound();
            // showSnackBarWidget(
            //   NavigationService.navigatorKey.currentContext!.t.usernameNotFound,
            // );
            return {};
            // return response;
          }

          if (url.contains("pin-code/verify")) {
            final SharedPreferences prefs =
                await SharedPreferences.getInstance();
            // Save an String value to 'langSelected' key.

            // Remove all pref
            await prefs.clear();
            // Remove pincode in hive
            HiveTools().removePincode();

            showSnackBarAnErrorWasFoundWidget(NavigationService
                .navigatorKey.currentContext!.t.anErrorWasFound);

            // KYC Screen
            Navigator.of(NavigationService.navigatorKey.currentContext!,
                    rootNavigator: true)
                .pushAndRemoveUntil(
              MaterialPageRoute(
                builder: (BuildContext context) {
                  return const KYCScreen();
                },
              ),
              (_) => false,
            );
          }
          if (url.contains("refresh-token")) {
            print('Api Error : POST Json statusCode > $url');
            showSnackBarWidget(NavigationService
                .navigatorKey.currentContext!.t.usernameNotFound);
            return {};
            // return response;
          }
        }
        return response.statusCode;
        // throw Exception('Error POST Json in ${response.statusCode}.');
      }
    } catch (err) {
      print('Api Error : POST Json catch: ${err.toString()} $url');
      print('Api Error : POST Json catch : $params');
      // return null;
    } finally {
      /// Stop Return
    }
  }

  /// with PATCH
  static Future<dynamic> fetchPatchJson(
      {required Map<String, dynamic> params,
      required String url,
      required Map<String, String> headers}) async {
    try {
      // return 200;
      var response = await http.patch(Uri.parse(url),
          headers: {'Content-Type': 'application/json', ...headers},
          body: jsonEncode(params));

      print('fetchPatchJson : ${response.statusCode.toString()} $url');

      if (response.statusCode == 200 || response.statusCode == 201) {
        // var jsonResponse = jsonDecode(response.body);

        print('fetchPatchJson statusCode : ${response.statusCode}  >> $url');
        return response.statusCode.toString();
      } else {
        if (response.statusCode == 401) {
          // showError401();
          EWorkFlowThreads().refreshTokenThreads();
        }
        if (response.statusCode == 500) {
          var jsonResponse = jsonDecode(response.body);
          // showError500(jsonResponse);
        }

        throw Exception('Error PATCH in ${response.statusCode}.');
      }
    } catch (err) {
      print('Api Error : PATCH : ${err.toString()} $url');
      print('Api Error : PATCH : $params');
      return null;
    } finally {
      /// Stop Return
    }
  }

  /// with multipart from data
  static Future<dynamic> fetchPostUpload(
      {required Map<String, dynamic> params,
      required String url,
      required Map<String, String> headers}) async {
    try {
      // var request = new http.MultipartRequest("POST", Uri.parse(url));
      // request.fields['FileType'] = '1';
      File filePath = params["filePath"];

      printLoggerDev("fetchPostUpload filePath : ${filePath.path}");
      printLoggerDev("fetchPostUpload url : ${url}");
      printLoggerDev("fetchPostUpload headers : ${headers}");

      var request = http.MultipartRequest("POST", Uri.parse(url));
      request.headers.addAll(headers);
      request.fields['FileType'] = '1';
      request.files
          .add(await http.MultipartFile.fromPath("File", filePath.path));
      var response = await request.send();
      print("fetchPostUpload response.statusCode : ${response.statusCode}");
      print("fetchPostUpload upload headers : ${response.headers}");

      print("fetchPostUpload upload stream: ${response.stream}");

      // var response = await http.post(Uri.parse(url), body: params);

      if (response.statusCode == 200 || response.statusCode == 201) {
        var responseData = await response.stream.toBytes();
        var responseString = String.fromCharCodes(responseData);

        var jsonResponse = jsonDecode(responseString);

        print("fetchPostUpload upload res: ${jsonResponse}");
        return jsonResponse;
      } else {
        if (response.statusCode == 401) {
          // showError401();
          EWorkFlowThreads().refreshTokenThreads();
        }

        if (response.statusCode == 413) {
          showErrorUpload413();
        }
        if (response.statusCode == 500) {
          var responseData = await response.stream.toBytes();
          var responseString = String.fromCharCodes(responseData);

          var jsonResponse = jsonDecode(responseString);
          // showError500(jsonResponse);
        }
        throw Exception(
            'Error with multipart from data in ${response.statusCode}.');
      }
    } on Exception catch (err) {
      // print('Api Error : Multipart from data : ${err.toString()} $url');
      print('Api Error with multipart from datain $params ${err.toString()}');
      // return null;
      rethrow;
    } finally {
      /// Stop Return
    }
  }
}
