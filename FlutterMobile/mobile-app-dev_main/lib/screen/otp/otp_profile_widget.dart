import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class OtpProfileWidget extends StatefulWidget {
  String employeePicture;
  OtpProfileWidget({super.key, this.employeePicture = ""});

  @override
  State<OtpProfileWidget> createState() => _OtpProfileWidgetState();
}

class _OtpProfileWidgetState extends State<OtpProfileWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  Widget imageDefault() {
    return const CircleAvatar(
      backgroundColor: Colors.white,
      minRadius: 50,
      maxRadius: 70,
      backgroundImage: AssetImage("assets/icons/default/default_picture.png"),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(0.0),
      child: widget.employeePicture.isNotEmpty
          ? CircleAvatar(
              radius: 74.0,
              backgroundColor: Colors.white,
              child: CircleAvatar(
                minRadius: 50,
                maxRadius: 70,
                backgroundColor: Colors.white,
                // backgroundImage: ,
                // backgroundImage: NetworkImage(
                //   widget.employeePicture,
                // ),
                child: ClipOval(
                  child: CachedNetworkImage(
                    imageUrl: widget.employeePicture,
                    placeholder: (context, url) => imageDefault(),
                    errorWidget: (context, url, error) => imageDefault(),
                  ),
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
    );
    // return Padding(
    //   padding: EdgeInsets.all(8.0),
    //   child: widget.employeePicture.isNotEmpty
    //       ? CircleAvatar(
    //           radius: 74.0,
    //           backgroundColor: Colors.white,
    //           child: CircleAvatar(
    //             minRadius: 50,
    //             maxRadius: 70,
    //             backgroundColor: Colors.white,
    //             backgroundImage: NetworkImage(
    //               widget.employeePicture,
    //             ),
    //           ),
    //         )
    //       : const CircleAvatar(
    //           backgroundColor: Colors.white,
    //           minRadius: 50,
    //           maxRadius: 70,
    //           backgroundImage:
    //               AssetImage("assets/icons/default/default_picture.png"),
    //         ),
    // );
  }
}
