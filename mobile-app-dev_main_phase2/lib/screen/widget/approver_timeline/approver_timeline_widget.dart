import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hi_tech_app/common/helper/formatter_date_helper.dart';
import 'package:intl/intl.dart';

import '../../../common/constants/colors.dart';
import '../../../common/helper/general_helper.dart';
import '../../../models/form/get_approver/get_approver_model.dart';
import '../profile_widget.dart';

class ApproverTimelineWidget extends StatefulWidget {
  final ItemApprover itemProfile;
  const ApproverTimelineWidget({super.key, required this.itemProfile});

  @override
  State<ApproverTimelineWidget> createState() => _ProfileTimelineWidgetState();
}

class _ProfileTimelineWidgetState extends State<ApproverTimelineWidget> {
  String approveName = "";
  String approve = "";
  String dateAprove = "";
  String approvePicture = "";
  int approveStatus = 0;
  String approveStatusName = "";
  late Color approveStatusColor;
  DateTime? approveDate;
  String approveDateStr = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    print('profile timeline itemProfile : ${widget.itemProfile}');
    ItemApprover itemProfileData = widget.itemProfile;

    printLogger("approveDate itemProfileData : ${itemProfileData.toJson()}");
    approveName = itemProfileData.approveName ?? "";
    approveStatus = itemProfileData.status ?? 0;
    approvePicture = itemProfileData.approvePicture ?? "";
    // approveDate = itemProfileData.approveDate;

    DateFormat formatterTime = DateFormat('dd/MM/yyyy HH:mm');

    printLoggerDev("approveDate approveDate : ${approveDate.runtimeType}");
    // approveDateStr =
    //     approveDate == null ? '-' : formatterTime.format(approveDate!);
    printLogger(
        "approveDate xxx ${approveName} approveDate: ${itemProfileData.approveDate}");
    approveDateStr = itemProfileData.approveDate == null
        ? ''
        : formatterddMMyyyHHmmHelper(
            DateTime.parse(itemProfileData.approveDate));

    // approveDateStr = "-";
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
