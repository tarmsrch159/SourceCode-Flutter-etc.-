import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hi_tech_app/models/profile_model.dart';

import '../../cubit/profile/profile_cubit.dart';
import '../setting/setting_screen.dart';

Widget imageDefault() {
  return const CircleAvatar(
    backgroundColor: Colors.white,
    minRadius: 50,
    maxRadius: 70,
    backgroundImage: AssetImage("assets/icons/default/default_picture.png"),
  );
}

Widget profileWidget(BuildContext context) {
  return InkWell(
    onTap: () {
      Navigator.of(context, rootNavigator: false).push(
        MaterialPageRoute(
          builder: (context) => const SettingScreen(),
        ),
      );
    },
    child: Container(
      margin: EdgeInsets.only(left: 2),
      child: Padding(
        padding: EdgeInsets.all(0.0),
        child: BlocBuilder<ProfileCubit, ProfileState>(
          builder: (context, state) {
            if (state is ProfileLoaded) {
              Map item = state.item;
              ProfileModel dataItem = item['item'];
              var employeePicture = dataItem.employeePicture;
              return employeePicture.isNotEmpty
                  ? CircleAvatar(
                      minRadius: 25,
                      maxRadius: 25,
                      backgroundColor: Colors.white,
                      // backgroundImage: NetworkImage(employeePicture),

                      child: ClipOval(
                        child: CachedNetworkImage(
                          imageUrl: employeePicture,
                          placeholder: (context, url) => imageDefault(),
                          errorWidget: (context, url, error) => imageDefault(),
                        ),
                      ),
                    )
                  : const CircleAvatar(
                      backgroundColor: Colors.white,
                      backgroundImage: AssetImage(
                          "assets/icons/default/default_picture.png"),
                    );
            }
            return const CircleAvatar(
              // backgroundColor: Colors.transparent,
              backgroundColor: Colors.white,
              backgroundImage:
                  AssetImage("assets/icons/default/default_picture.png"),
            );
          },
        ),
      ),
    ),
  );
}

Widget profileInfoWidget(BuildContext context) {
  return Padding(
    padding: EdgeInsets.all(8.0),
    child: BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        if (state is ProfileLoaded) {
          Map item = state.item;
          ProfileModel dataItem = item['item'];
          var employeePicture = dataItem.employeePicture;
          return employeePicture.isNotEmpty
              ? CircleAvatar(
                  minRadius: 50,
                  maxRadius: 70,
                  backgroundColor: Colors.white,
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: employeePicture,
                      placeholder: (context, url) => imageDefault(),
                      errorWidget: (context, url, error) => imageDefault(),
                    ),
                  ),
                  // backgroundImage: NetworkImage(
                  //   employeePicture,
                  // ),
                )
              : const CircleAvatar(
                  backgroundColor: Colors.transparent,
                  minRadius: 50,
                  maxRadius: 70,
                  backgroundImage:
                      AssetImage("assets/icons/default/default_picture.png"),
                );
        }
        return const CircleAvatar(
          backgroundColor: Colors.transparent,
          minRadius: 50,
          maxRadius: 70,
          backgroundImage:
              AssetImage("assets/icons/default/default_picture.png"),
        );
      },
    ),
  );
}

Widget profileInfoOtpWidget(BuildContext context, employeePicture) {
  return Padding(
    padding: EdgeInsets.all(8.0),
    child: employeePicture.isNotEmpty
        ? CircleAvatar(
            radius: 74.0,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              minRadius: 50,
              maxRadius: 70,
              backgroundImage: NetworkImage(
                employeePicture,
              ),
            ),
          )
        : const CircleAvatar(
            backgroundColor: Colors.white,
            minRadius: 50,
            maxRadius: 70,
            backgroundImage:
                AssetImage("assets/icons/default/default_picture.png"),
          ),
    // child: BlocBuilder<ProfileCubit, ProfileState>(
    //   builder: (context, state) {
    //     if (state is ProfileLoaded) {
    //       Map item = state.item;
    //       ProfileModel dataItem = item['item'];
    //       var employeePicture = dataItem.employeePicture;
    //       return employeePicture.isNotEmpty
    //           ? CircleAvatar(
    //               radius: 74.0,
    //               backgroundColor: Colors.white,
    //               child: CircleAvatar(
    //                 minRadius: 50,
    //                 maxRadius: 70,
    //                 backgroundImage: NetworkImage(
    //                   employeePicture,
    //                 ),
    //               ),
    //             )
    //           : const CircleAvatar(
    //               backgroundColor: Colors.white,
    //               minRadius: 50,
    //               maxRadius: 70,
    //               backgroundImage:
    //                   AssetImage("assets/icons/default/default_picture.png"),
    //             );
    //     }
    //     return const CircleAvatar(
    //       backgroundColor: Colors.white,
    //       minRadius: 50,
    //       maxRadius: 70,
    //       backgroundImage:
    //           AssetImage("assets/icons/default/default_picture.png"),
    //     );
    //   },
    // ),
  );
}
