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
  return Container(
    // width: 120.0,
    child: Row(
      // mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 14.0,
          ),
        ),
        Expanded(
          flex: 1,
          child: Text(
            " $text",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 14.0,
            ),
          ),
        )
      ],
    ),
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
          alignment: Alignment.topCenter,
          children: [
            Container(
              // padding: EdgeInsets.only(top: 30.0),
              height: 270.0,
              // height: 350.0,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: AssetImage('assets/images/header_profile.jpg'),
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(25),
                  bottomRight: Radius.circular(25),
                ),
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: 20.0),
              //  margin: EdgeInsets.only(top: 40.0),
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Column(
                children: [
                  // const SizedBox(height: 15),
                  Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: Text(
                        context.t.personalInfo,
                        style: const TextStyle(
                            fontSize: 16.0,
                            color: Colors.white,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // * รายละเอียดของผู้ใช้งาน
                      Expanded(
                        flex: 1,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Name and Last name.
                            Text(
                              employeeName,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 14.0,
                              ),
                            ),
                            // SizedBox(height: 5.0),

                            // Position
                            Text(
                              "${positionName}",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.0,
                              ),
                            ),
                            // Text(
                            //   "Develop",
                            //   style: TextStyle(color: Colors.white),
                            // ),
                            SizedBox(height: 10.0),

                            // Personal info
                            personalDetailWidget(
                                context.t.employeeCode, "${employeeCode}"),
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
                      ),
                      // SizedBox(width: 10.0),

                      // * Profile image kyc
                      Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // * Profile images
                          OtpProfileWidget(employeePicture: employeePicture),
                        ],
                      ),
                    ],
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
