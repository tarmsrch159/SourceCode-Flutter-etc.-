import 'package:easy_loading_button/easy_loading_button.dart';
import 'package:flutter/material.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';

import '../common/constants/colors.dart';
import '../gen/strings.g.dart';
import '../threads/eworkflow/eworkflow_threads.dart';
import 'pdpa_screen.dart';
import 'tabbar/root_screen.dart';
import 'widget/tools/show_snack_bar_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isUsernameValid(String username) => username.length > 0;
  bool isPasswordValid(String password) => password.length > 0;

  TextEditingController usernameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String? MSG_INVALID_USERNAME = "ชื่อผู้ใช้ไม่ถูกต้อง";
  String? MSG_INVALID_PASSWORD = "รหัสผ่านไม่ถูกต้อง";

  bool loadingBool = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // Clean up the controller when the widget is disposed.
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Widget textFormFieldUsernameWidget() {
    return TextFormField(
      controller: usernameController,
      onSaved: (String? value) {
        debugPrint('username onSaved "$value"');
      },
      validator: (_) {
        if (isUsernameValid(_!))
          return null;
        else
          return MSG_INVALID_USERNAME;
      },
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      style: const TextStyle(
        fontSize: 12.0,
        color: Colors.black,
      ),
      decoration: InputDecoration(
        prefixIcon: const Icon(
          Icons.person_2_outlined,
          color: Colors.grey,
        ),
        filled: true,
        hintStyle: const TextStyle(
          color: Color.fromARGB(255, 250, 149, 149),
        ),
        hintText: "Username",
        fillColor: Colors.white,
        isCollapsed: true,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(10.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 1,
            color: Color.fromARGB(255, 206, 203, 203),
          ),
          borderRadius: BorderRadius.circular(10.0), //<-- SEE HERE
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 1,
            color: Color.fromARGB(255, 206, 203, 203),
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 2,
            color: Colors.red,
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorStyle: const TextStyle(
          fontSize: 14.0,
        ),
      ),
    );
  }

  Widget textFormFieldUPasswordWidget() {
    return TextFormField(
      controller: passwordController,
      validator: (_) {
        if (isPasswordValid(_!))
          return null;
        else
          return MSG_INVALID_PASSWORD;
      },
      obscureText: true,
      textAlign: TextAlign.start,
      textAlignVertical: TextAlignVertical.center,
      style: const TextStyle(
        fontSize: 12.0,
        color: Colors.black,
      ),
      decoration: InputDecoration(
        prefixIcon: const Icon(
          Icons.key,
          color: Colors.grey,
        ),
        filled: true,
        hintStyle: const TextStyle(
          color: Color.fromARGB(255, 250, 149, 149),
        ),
        hintText: "Password",
        fillColor: Colors.white,
        isCollapsed: true,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(10.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 1,
            color: Color.fromARGB(255, 206, 203, 203),
          ),
          borderRadius: BorderRadius.circular(10.0), //<-- SEE HERE
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 1,
            color: Color.fromARGB(255, 206, 203, 203),
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: const BorderSide(
            width: 2,
            color: Colors.red,
          ),
          borderRadius: BorderRadius.circular(10.0),
        ),
        errorStyle: const TextStyle(
          fontSize: 14.0,
        ),
      ),
    );
  }

  Widget langButtom() {
    return Column(
      children: [
        Row(
          children: [
            /// TH
            ElevatedButton(
              child: Text('ไทย'),
              style: ButtonStyle(
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                fixedSize: MaterialStateProperty.all(Size(110, 40)),
                backgroundColor: MaterialStateProperty.all(buttonColor),
              ),
              onPressed: () {
                AppLocale.th.languageCode;
                var nextLocale = AppLocale.th;
                LocaleSettings.setLocale(nextLocale);
              },
            ),

            /// EN
            ElevatedButton(
              child: Text('English'),
              style: ButtonStyle(
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                fixedSize: MaterialStateProperty.all(Size(110, 40)),
                backgroundColor: MaterialStateProperty.all(buttonColor),
              ),
              onPressed: () {
                AppLocale.en.languageCode;
                var nextLocale = AppLocale.en;
                LocaleSettings.setLocale(nextLocale);
              },
            )
          ],
        ),
        Row(
          children: [
            /// VI
            ElevatedButton(
              child: Text('Vietnames'),
              style: ButtonStyle(
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                fixedSize: MaterialStateProperty.all(Size(110, 40)),
                backgroundColor: MaterialStateProperty.all(buttonColor),
              ),
              onPressed: () {
                AppLocale.vn.languageCode;
                var nextLocale = AppLocale.vn;
                LocaleSettings.setLocale(nextLocale);
              },
            ),

            /// LA
            ElevatedButton(
              child: Text('Lao'),
              style: ButtonStyle(
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                fixedSize: MaterialStateProperty.all(Size(100, 40)),
                backgroundColor: MaterialStateProperty.all(buttonColor),
              ),
              onPressed: () {
                AppLocale.lo.languageCode;
                var nextLocale = AppLocale.lo;
                LocaleSettings.setLocale(nextLocale);
              },
            ),
          ],
        ),
        Row(
          children: [
            /// KH
            ElevatedButton(
              child: Text('Khmer'),
              style: ButtonStyle(
                shape: MaterialStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                fixedSize: MaterialStateProperty.all(Size(110, 40)),
                backgroundColor: MaterialStateProperty.all(buttonColor),
              ),
              onPressed: () {
                AppLocale.cb.languageCode;
                var nextLocale = AppLocale.cb;
                LocaleSettings.setLocale(nextLocale);
              },
            )
          ],
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var langContextApp = context.t;
    return Scaffold(
      body: Container(
        color: Colors.white,
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Center(
                  child: Container(
                      width: 200,
                      child:
                          Image.asset('assets/images/splash_screen_logo.png')),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 40.0, bottom: 40.0),
                  child: Text(
                    langContextApp.loginToYourAccount,
                    style: const TextStyle(fontSize: 14, color: Colors.black),
                  ),
                ),
                Container(
                  width: 280.0,
                  child: Column(children: [
                    // Username textfield
                    textFormFieldUsernameWidget(),
                    const SizedBox(height: 30.0),
                    // Password textfield
                    textFormFieldUPasswordWidget(),
                    const SizedBox(height: 30.0),
                    // button login
                    // ElevatedButton(
                    //   child: Text(langContextApp.login),
                    //   style: ButtonStyle(
                    //     shape:
                    //         MaterialStateProperty.all<RoundedRectangleBorder>(
                    //       RoundedRectangleBorder(
                    //         borderRadius: BorderRadius.circular(18.0),
                    //       ),
                    //     ),
                    //     fixedSize: MaterialStateProperty.all(Size(280, 40)),
                    //     backgroundColor: MaterialStateProperty.all(buttonColor),
                    //   ),
                    //   onPressed: () {
                    //     String? username = usernameController.text;
                    //     String? password = passwordController.text;

                    //     print('login username : ${usernameController.text}');
                    //     print('login password : ${passwordController.text}');

                    //     FocusScope.of(context).requestFocus(new FocusNode());

                    //     if (username.isNotEmpty && password.isNotEmpty) {
                    //       setState(() {
                    //         loadingBool = true;
                    //       });
                    //       // Core service.
                    //       EWorkFlowThreads()
                    //           .authThreads(username, password)
                    //           .then((value) async {
                    //         // showSnackBarWidget('Login successful');
                    //         setState(() {
                    //           loadingBool = false;
                    //         });
                    //       });
                    //     } else {
                    //       showSnackBarWidget(
                    //           context.t.usernameAndPasswordWereNotEntered);
                    //     }
                    //   },
                    // ),

                    // Button login lib
                    EasyButton(
                      idleStateWidget: Text(
                        langContextApp.login,
                        style: const TextStyle(
                          color: Colors.white,
                        ),
                      ),
                      loadingStateWidget: const CircularProgressIndicator(
                        strokeWidth: 3.0,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.white,
                        ),
                      ),
                      useEqualLoadingStateWidgetDimension: true,
                      useWidthAnimation: false,
                      width: 280.0,
                      height: 40.0,
                      borderRadius: 40.0,
                      elevation: 2.0,
                      contentGap: 6.0,
                      buttonColor: buttonColor,
                      onPressed: () async {
                        // After [onPressed], it will trigger animation running backwards, from end to beginning
                        String? username = usernameController.text;
                        String? password = passwordController.text;

                        print('login username : ${usernameController.text}');
                        print('login password : ${passwordController.text}');

                        FocusScope.of(context).requestFocus(new FocusNode());

                        if (username.isNotEmpty && password.isNotEmpty) {
                          setState(() {
                            loadingBool = true;
                          });
                          // Core service.
                          EWorkFlowThreads()
                              .authThreads(username, password)
                              .then((value) async {
                            // showSnackBarWidget('Login successful');
                            setState(() {
                              loadingBool = false;
                            });
                          });
                        } else {
                          showSnackBarWidget(
                              context.t.usernameAndPasswordWereNotEntered);
                        }
                        await Future.delayed(
                            const Duration(milliseconds: 2000), () => 42);

                        return () {
                          // Optional returns is returning a VoidCallback that will be called
                          // after the animation is stopped at the beginning.
                          // A best practice would be to do time-consuming task in [onPressed],
                          // and do page navigation in the returned VoidCallback.
                          // So that user won't missed out the reverse animation.
                        };
                      },
                    ),

                    /// Lang test.
                    // langButtom();
                  ]),
                ),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  '${langContextApp.login} Hi-Group',
                  style: const TextStyle(
                    color: labelColor,
                  ),
                ),
              ),
            ),
            loadingBool == true
                ? Center(
                    child: loadingIndicator(),
                  )
                : const SizedBox(),
          ],
        ),
      ),
    );
  }
}
