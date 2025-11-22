import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/common/helper/formatter_date_helper.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';

import '../../cubit/profile/profile_cubit.dart';
import '../../gen/strings.g.dart';
import '../../models/profile_model.dart';
import '../otp/otp_profile_widget.dart';
import '../widget/profile_widget.dart';

Widget personalDetailWidget(label, text) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      Text(
        label,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
      Text(
        " $text",
        style: TextStyle(color: Colors.white),
      )
    ],
  );
}

// final Future<String> _getProfile = Future<String>.delayed(
//   const Duration(seconds: 2),
//   () => 'Data Loaded',
// );

Widget headerOtp(
  BuildContext context, {
  employeeName = "",
  positionName = "",
  employeeCode = "",
  personalId = "",
  birthDate = "",
  startWorkDate = "",
  employeePicture = "",
}) {
  printLoggerDev("startWorkDate : $startWorkDate");
  printLoggerDev("employeePicture : $employeePicture");
  return Row(
    children: <Widget>[
      Expanded(
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              // height: 280.0,
              height: 350.0,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                    fit: BoxFit.cover,
                    image: AssetImage('assets/images/header_profile.jpg'),
                  ),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  )),
            ),
            Container(
              margin: EdgeInsets.only(top: 40.0),
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name and Last name.
                      Text(
                        employeeName,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 10.0),

                      // Position
                      Text(
                        positionName,
                        style: TextStyle(color: Colors.white),
                      ),
                      // Text(
                      //   "Develop",
                      //   style: TextStyle(color: Colors.white),
                      // ),
                      SizedBox(height: 10.0),

                      // Personal info
                      personalDetailWidget(
                          context.t.employeeCode, employeeCode),
                      personalDetailWidget(context.t.idKyc, personalId),

                      // birthDate
                      Builder(builder: (context) {
                        if (birthDate != "") {
                          return personalDetailWidget(
                            context.t.birthday,
                            formatterddMMyyyyHelper(
                              DateTime.parse(birthDate),
                            ),
                          );
                        }
                        return const SizedBox();
                      }),

                      // startWorkDate
                      Builder(builder: (context) {
                        if (startWorkDate != "") {
                          return personalDetailWidget(
                            context.t.workStartDate,
                            formatterddMMyyyyHelper(
                              DateTime.parse(startWorkDate),
                            ),
                          );
                        }
                        return const SizedBox();
                      }),
                    ],
                  ),
                  SizedBox(width: 10.0),
                  // * Profile image kyc
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        OtpProfileWidget(employeePicture: employeePicture),
                        // profileInfoOtpWidget(context, employeePicture)
                        // Profile kyc
                        // FutureBuilder<String>(
                        //   future:
                        //       _getProfile, // a previously-obtained Future<String> or null
                        //   builder: (BuildContext context,
                        //       AsyncSnapshot<String> snapshot) {
                        //     List<Widget> children;
                        //     if (snapshot.hasData) {
                        //       children = <Widget>[
                        //         const Icon(
                        //           Icons.check_circle_outline,
                        //           color: Colors.green,
                        //           size: 60,
                        //         ),
                        //         Padding(
                        //           padding: const EdgeInsets.only(top: 16),
                        //           child: Text('Result: ${snapshot.data}'),
                        //         ),
                        //       ];
                        //     } else if (snapshot.hasError) {
                        //       children = <Widget>[
                        //         const Icon(
                        //           Icons.error_outline,
                        //           color: Colors.red,
                        //           size: 60,
                        //         ),
                        //         Padding(
                        //           padding: const EdgeInsets.only(top: 16),
                        //           child: Text('Error: ${snapshot.error}'),
                        //         ),
                        //       ];
                        //     } else {
                        //       children = const <Widget>[
                        //         SizedBox(
                        //           width: 60,
                        //           height: 60,
                        //           child: CircularProgressIndicator(),
                        //         ),
                        //         Padding(
                        //           padding: EdgeInsets.only(top: 16),
                        //           child: Text('Awaiting result...'),
                        //         ),
                        //       ];
                        //     }
                        //     return Center(
                        //       child: Column(
                        //         mainAxisAlignment: MainAxisAlignment.center,
                        //         children: children,
                        //       ),
                        //     );
                        //   },
                        // ),
                        // Builder(builder: (context) {
                        //   return profileInfoOtpWidget(context, employeePicture);
                        // }),
                        // BlocBuilder<ProfileCubit, ProfileState>(
                        //   builder: (context, state) {
                        //     if (state is ProfileLoaded) {
                        //       Map item = state.item;
                        //       ProfileModel dataItem = item['item'];
                        //       var employeeName = dataItem.employeeName;
                        //       var positionName = dataItem.positionName;
                        //       return Column(
                        //         children: [
                        //           Text(
                        //             employeeName,
                        //             style: TextStyle(
                        //               fontSize: 16.0,
                        //               color: Colors.white,
                        //               fontWeight: FontWeight.w300,
                        //             ),
                        //           ),
                        //           Text(
                        //             positionName,
                        //             style: TextStyle(
                        //               fontSize: 14.0,
                        //               color: Colors.white,
                        //               fontWeight: FontWeight.w300,
                        //             ),
                        //           )
                        //         ],
                        //       );
                        //     }
                        //     return Container();
                        //   },
                        // ),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      )
    ],
  );
}
