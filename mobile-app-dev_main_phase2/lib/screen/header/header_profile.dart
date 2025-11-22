import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/profile/profile_cubit.dart';
import '../../models/profile_model.dart';
import '../widget/profile_widget.dart';

Widget headerProfile(BuildContext context) {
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
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  profileInfoWidget(context),
                  BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      if (state is ProfileLoaded) {
                        Map item = state.item;
                        ProfileModel dataItem = item['item'];
                        var employeeName = dataItem.employeeName;
                        var positionName = dataItem.positionName;
                        return Column(
                          children: [
                            Text(
                              employeeName,
                              style: TextStyle(
                                fontSize: 16.0,
                                color: Colors.white,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                            Text(
                              positionName,
                              style: TextStyle(
                                fontSize: 14.0,
                                color: Colors.white,
                                fontWeight: FontWeight.w300,
                              ),
                            )
                          ],
                        );
                      }
                      return Container();
                    },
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
