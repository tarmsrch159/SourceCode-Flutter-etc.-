import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../common/constants/colors.dart';
import '../../common/helper/general_helper.dart';
import '../../models/leave_timeline_model.dart';
import '../widget/profile_widget.dart';

class ProfileTimelineWidget extends StatefulWidget {
  final LeaveTimelineItem itemProfile;
  const ProfileTimelineWidget({super.key, required this.itemProfile});

  @override
  State<ProfileTimelineWidget> createState() => _ProfileTimelineWidgetState();
}

class _ProfileTimelineWidgetState extends State<ProfileTimelineWidget> {
  String approveName = "";
  String approve = "";
  String dateAprove = "";
  String approvePicture = "";
  int approveStatus = 0;
  String approveStatusName = "";
  late Color approveStatusColor;
  late DateTime approveDate;
  String approveDateStr = "";
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    print('profile timeline itemProfile : ${widget.itemProfile}');
    LeaveTimelineItem itemProfileData = widget.itemProfile;
    approveName = itemProfileData.approveName;
    approveStatus = itemProfileData.status;
    approvePicture = itemProfileData.approvePicture;
    approveDate = itemProfileData.approveDate;
    final DateFormat formatterTime = DateFormat('dd/MM/yyyy HH:mm');
    approveDateStr = formatterTime.format(approveDate);
    approveStatusName = mapStatusApprove(approveStatus);
    approveStatusColor = statusWiatingColor;

    // Waiting Approve
    if (approveStatus == 101) {
      approveStatusColor = statusWiatingColor;
    }
    // Approve
    if (approveStatus == 102) {
      approveStatusColor = statusApproveXColor;
    }

    if (approveStatus == 103) {
      approveStatusColor = statusNotApproveColor;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: approvePicture.isNotEmpty
              ? CircleAvatar(
                  radius: 25,
                  backgroundColor: Colors.white,
                  // backgroundImage: NetworkImage(approvePicture),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: approvePicture,
                      placeholder: (context, url) => imageDefault(),
                      errorWidget: (context, url, error) => imageDefault(),
                    ),
                  ),
                )
              : const CircleAvatar(
                  backgroundColor: Colors.transparent,
                  minRadius: 50,
                  maxRadius: 70,
                  backgroundImage:
                      AssetImage("assets/icons/default/default_picture.png"),
                ),
        ),
        Container(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(approveName),
              Text(
                approveStatusName,
                style: TextStyle(color: approveStatusColor),
              ),
              Text(approveDateStr),
            ],
          ),
        )
      ],
    );
  }
}
