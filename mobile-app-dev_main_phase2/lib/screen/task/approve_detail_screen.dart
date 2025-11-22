import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/cubit/leave_detail/leave_detail_cubit.dart';
import 'package:hi_tech_app/cubit/leave_timeline/leave_timeline_cubit.dart';
import 'package:hi_tech_app/cubit/profile/profile_cubit.dart';
import 'package:hi_tech_app/screen/task/my_timeline_tile_widget.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';
import 'package:hi_tech_app/threads/eworkflow/eworkflow_threads.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:timeline_tile/timeline_tile.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../gen/strings.g.dart';
import '../../models/leave_detail_model.dart';
import '../../models/leave_timeline_model.dart';
import '../../models/profile_model.dart';
import '../../models/task_home_model.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../widget/iconButtonBack.dart';
import '../widget/profile_widget.dart';
import 'profile_timeline_widget.dart';

class ApproveDetail extends StatefulWidget {
  final bool boxBtnApprove;
  final Params params;
  final bool screenApprove;
  final String profileImageReq;
  final String profileNameReq;
  final String profilePositionReq;
  final int actionTypeStatus;
  const ApproveDetail({
    super.key,
    required this.boxBtnApprove,
    required this.params,
    this.screenApprove = false,
    this.profileImageReq = "",
    this.profileNameReq = "",
    this.profilePositionReq = "",
    this.actionTypeStatus = 0,
  });

  @override
  State<ApproveDetail> createState() => _ApproveDetailState();
}

class _ApproveDetailState extends State<ApproveDetail> {
  late Params params;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    params = widget.params;
    printLoggerDev("ApproveDetail params xx : ${params.toJson()}");

    printLoggerDev("ApproveDetail params toRawJson : ${params.toRawJson()}");
    printLoggerDev(
        "ApproveDetail actionTypeStatus : ${widget.actionTypeStatus}");
    var paramsToRaw = params.toRawJson();
    fetchLeaveDetailApiCubit(paramsToRaw);
    fetchLeaveTimelineApiCubit(paramsToRaw);
  }

  Widget _rowProfileWidget() {
    return Container(
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                BlocBuilder<ProfileCubit, ProfileState>(
                  builder: (context, state) {
                    if (state is ProfileLoaded) {
                      Map item = state.item;
                      ProfileModel dataItem = item['item'];
                      var employeePicture = dataItem.employeePicture;

                      return employeePicture.isNotEmpty
                          ? CircleAvatar(
                              minRadius: 50,
                              maxRadius: 50,
                              backgroundImage: NetworkImage(
                                employeePicture,
                              ),
                            )
                          : const CircleAvatar(
                              backgroundColor: Colors.transparent,
                              minRadius: 50,
                              maxRadius: 50,
                              backgroundImage: AssetImage(
                                  "assets/icons/default/default_picture.png"),
                            );
                    }
                    return const CircleAvatar(
                      backgroundColor: Colors.transparent,
                      minRadius: 50,
                      maxRadius: 70,
                      backgroundImage: AssetImage(
                          "assets/icons/default/default_picture.png"),
                    );
                  },
                )
              ],
            ),
          ),
          SizedBox(width: 20),
          BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoaded) {
                Map item = state.item;
                ProfileModel dataItem = item['item'];
                var employeeName = dataItem.employeeName;
                var positionName = dataItem.positionName;
                return Flexible(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(employeeName),
                      Text(
                        positionName,
                        style:
                            TextStyle(color: Color(0xffA0A0A0), fontSize: 12),
                      ),
                    ],
                  ),
                );
              }
              return Container();
            },
          ),
        ],
      ),
    );
  }

  Widget _rowProfileRequestWidget() {
    return Container(
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                widget.profileImageReq.isNotEmpty
                    ? CircleAvatar(
                        minRadius: 50,
                        maxRadius: 50,
                        backgroundColor: Colors.white,
                        // backgroundImage: NetworkImage(
                        //   widget.profileImageReq,
                        // ),
                        child: ClipOval(
                          child: CachedNetworkImage(
                            imageUrl: widget.profileImageReq,
                            placeholder: (context, url) => imageDefault(),
                            errorWidget: (context, url, error) =>
                                imageDefault(),
                          ),
                        ),
                      )
                    : const CircleAvatar(
                        backgroundColor: Colors.transparent,
                        minRadius: 50,
                        maxRadius: 50,
                        backgroundImage: AssetImage(
                            "assets/icons/default/default_picture.png"),
                      ),
              ],
            ),
          ),
          SizedBox(width: 20),
          Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(widget.profileNameReq),
                Text(
                  widget.profilePositionReq,
                  style: TextStyle(color: Color(0xffA0A0A0), fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _rowLeaveDetailWidget({label = '', textValue = ''}) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: Row(
        children: [
          /// Profile
          SizedBox(
              width: 100,
              child: Text(
                label,
                style: TextStyle(color: mainColor, fontSize: 12),
              )),
          SizedBox(width: 20),
          Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  textValue,
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var langContextApp = context.t;

    return Scaffold(
      appBar: AppBar(
        leading: iconButtonBack(context),
        flexibleSpace: const Image(
          image: AssetImage('assets/images/header_big.png'),
          fit: BoxFit.cover,
        ),
        title: Text(
          context.t.approval,
          style: TextStyle(fontSize: 14.0),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            /// Profile and detail.
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Color(0xffC4DCFF)),
                borderRadius: BorderRadius.all(Radius.circular(5.0)),
              ),
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 16.0, right: 16.0, bottom: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Profile
                    Padding(
                      padding: const EdgeInsets.only(top: 20),
                      child: widget.screenApprove
                          ? _rowProfileRequestWidget()
                          : _rowProfileWidget(),
                    ),

                    SizedBox(height: 10),

                    /// Leave Detail
                    Text(context.t.leaveDetail),

                    BlocBuilder<LeaveDetailCubit, LeaveDetailState>(
                      builder: (context, state) {
                        // if (state is LeaveDetailLoading) {
                        //   return Center(
                        //     child: loadingIndicator(),
                        //   );
                        // }
                        if (state is LeaveDetailLoaded) {
                          LeaveDetailModel? itemModel = state.item;
                          LeaveDetailItem itemDetail = itemModel!.item;
                          DateTime createDate = itemDetail.createDate;
                          DateTime startDate = itemDetail.startDate;
                          DateTime endDate = itemDetail.endDate;

                          final DateFormat formatterCreateDateTime =
                              DateFormat('dd/MM/yyyy HH:mm:ss');

                          final DateFormat formatterLeaveDateTime =
                              DateFormat('dd/MM/yyyy');

                          String _createDate =
                              formatterCreateDateTime.format(createDate);

                          String _startDate =
                              formatterLeaveDateTime.format(startDate);
                          String _endDate =
                              formatterLeaveDateTime.format(endDate);
                          String leaveDate =
                              "${_startDate} ${context.t.to} $_endDate";

                          String leaveFormat = itemDetail.subject;
                          String leaveTpye = itemDetail.leaveTypeName;
                          String remark = itemDetail.remark;
                          String fileName = itemDetail.file ?? "";

                          var imageFileName =
                              "assets/icons/default/default_file.png";

                          // .jpg
                          if (fileName.contains("jpg")) {
                            imageFileName = "assets/icons/default/jpg.png";
                          }

                          // .png
                          if (fileName.contains("png")) {
                            imageFileName = "assets/icons/default/png.png";
                          }

                          // pdf
                          if (fileName.contains("pdf")) {
                            imageFileName = "assets/icons/default/pdf1.png";
                          }

                          // excel
                          if (fileName.contains("xlsx") ||
                              fileName.contains("xls")) {
                            imageFileName = "assets/icons/default/excel.png";
                          }

                          // excel
                          if (fileName.contains("doc") ||
                              fileName.contains("docx")) {
                            imageFileName = "assets/icons/default/word.png";
                          }
                          return Column(
                            children: [
                              _rowLeaveDetailWidget(
                                  label: context.t.requestDate,
                                  textValue: _createDate),
                              _rowLeaveDetailWidget(
                                  label: context.t.leaveDate,
                                  textValue: leaveDate),
                              _rowLeaveDetailWidget(
                                  label: context.t.leaveFormat,
                                  textValue: leaveFormat),
                              _rowLeaveDetailWidget(
                                  label: context.t.leaveType,
                                  textValue: leaveTpye),
                              _rowLeaveDetailWidget(
                                label: context.t.remark,
                                textValue: remark,
                              ),
                              const SizedBox(height: 10),

                              /// File.
                              fileName.isNotEmpty
                                  ? Row(
                                      children: [
                                        SizedBox(
                                          width: 100,
                                          child: Align(
                                            alignment: Alignment.centerLeft,
                                            child: Image(
                                              image: AssetImage(imageFileName),
                                              color: null,
                                              fit: BoxFit.scaleDown,
                                              alignment: Alignment.center,
                                            ),
                                          ),
                                        ),
                                        SizedBox(width: 20),
                                        InkWell(
                                          onTap: () async {
                                            // var url =
                                            //     "https://api.hotfix.pmds.hitech.uniga.app/api/v1/mobile/file/donwload?EmployeeId=2008898354&LeaveTypeId=0&StartDate=2023-12-08%2000:00:00&EndDate=2023-12-08";
                                            var url = fileName;
                                            if (!await launchUrl(
                                              Uri.parse(url),
                                              mode: LaunchMode.inAppBrowserView,
                                            )) {
                                              throw Exception(
                                                  'Could not launch $url');
                                            }
                                          },
                                          child: Text(
                                            context.t.downloadDocument,
                                            style:
                                                const TextStyle(fontSize: 12),
                                          ),
                                        )
                                      ],
                                    )
                                  : SizedBox()
                              // Row(
                              //   children: [
                              //     SizedBox(
                              //       width: 100,
                              //       child: Align(
                              //         alignment: Alignment.centerLeft,
                              //         child: Icon(Icons.file_copy_outlined),
                              //       ),
                              //     ),
                              //     // Image.asset(
                              //     //     'assets/icons/default/pdf1.png'),
                              //     SizedBox(width: 20),
                              //     InkWell(
                              //       onTap: () async {
                              //         var url =
                              //             "https://api.hotfix.pmds.hitech.uniga.app/api/v1/mobile/file/donwload?EmployeeId=2008898354&LeaveTypeId=0&StartDate=2023-12-08%2000:00:00&EndDate=2023-12-08";

                              //         if (!await launchUrl(
                              //           Uri.parse(url),
                              //           mode: LaunchMode.inAppBrowserView,
                              //         )) {
                              //           throw Exception(
                              //               'Could not launch $url');
                              //         }

                              //         // String? externalStorageDirPath;
                              //         // externalStorageDirPath =
                              //         //     (await getApplicationDocumentsDirectory())
                              //         //         .absolute
                              //         //         .path;

                              //         // var _localPath = externalStorageDirPath;
                              //         // final savedDir = Directory(_localPath);
                              //         // if (!savedDir.existsSync()) {
                              //         //   await savedDir.create();
                              //         // }

                              //         // final taskId =
                              //         //     await FlutterDownloader.enqueue(
                              //         //   url: url,
                              //         //   headers: {}, // optional: header send with url (auth token etc)
                              //         //   savedDir:
                              //         //       'the path of directory where you want to save downloaded files',
                              //         //   showNotification:
                              //         //       true, // show download progress in status bar (for Android)
                              //         //   openFileFromNotification:
                              //         //       true, // click on notification to open downloaded file (for Android)
                              //         // );
                              //       },
                              //       child: Text("Download File",
                              //           style: TextStyle(
                              //             decoration: TextDecoration.underline,
                              //             decorationColor: Colors.black,
                              //             decorationStyle:
                              //                 TextDecorationStyle.dashed,
                              //             inherit: true,
                              //             fontSize: 12.0,
                              //           )),
                              //     ),
                              //   ],
                              // ),

                              // SizedBox(height: 20),
                            ],
                          );
                        }

                        return Column(
                          children: [
                            _rowLeaveDetailWidget(
                                label: context.t.requestDate, textValue: "-"),
                            _rowLeaveDetailWidget(
                                label: context.t.leaveDate, textValue: "-"),
                            _rowLeaveDetailWidget(
                                label: context.t.leaveFormat, textValue: "-"),
                            _rowLeaveDetailWidget(
                                label: context.t.leaveType, textValue: "-"),
                            _rowLeaveDetailWidget(
                                label: context.t.remark, textValue: "-"),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10),

            /// Timeline.
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffC4DCFF)),
                  borderRadius: BorderRadius.all(Radius.circular(5.0)),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20.0, vertical: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          context.t.approval,
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Flexible(
                        child:
                            BlocBuilder<LeaveTimelineCubit, LeaveTimelineState>(
                          builder: (context, state) {
                            // if (state is LeaveTimelineLoading) {
                            //   return Center(
                            //     child: Builder(
                            //       builder: (context) {
                            //         return loadingIndicator();
                            //       }
                            //     ),
                            //   );
                            // }
                            if (state is LeaveTimelineLoaded) {
                              LeaveTimelineModel? itemsModel = state.items;
                              List<LeaveTimelineItem> itemsTimelineItem =
                                  itemsModel!.items;
                              return Container(
                                child: ListView.builder(
                                    itemCount: itemsTimelineItem.length,
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      LeaveTimelineItem itemProfile =
                                          itemsTimelineItem[index];

                                      bool isFirst = false;
                                      bool isLast = false;
                                      bool isPast = false;

                                      if (index == 0) {
                                        isFirst = true;
                                        isPast = true;
                                      }
                                      if (index ==
                                          (itemsTimelineItem.length - 1)) {
                                        isFirst = false;
                                        isLast = true;
                                        isPast = false;
                                      }

                                      if (itemsTimelineItem.length == 1) {
                                        isFirst = true;
                                        isLast = true;
                                        isPast = true;
                                      }

                                      return Container(
                                        margin:
                                            EdgeInsets.symmetric(vertical: 2),
                                        child: MyTimeLineTileWidget(
                                          isFirst: isFirst,
                                          isLast: isLast,
                                          isPast: isPast,
                                          eventCard: ProfileTimelineWidget(
                                            itemProfile: itemProfile,
                                          ),
                                        ),
                                      );
                                    }),
                              );
                            }
                            return Center(
                              child: Text(context.t.dataNotFound),
                            );
                          },
                        ),
                        // child: ListView(
                        //   children: [
                        //     /// start timeline
                        //     MyTimeLineTileWidget(
                        //       isFirst: true,
                        //       isLast: false,
                        //       isPast: true,
                        //       eventCard: ProfileTimelineWidget(),
                        //     ),

                        //     /// middle timeline
                        //     MyTimeLineTileWidget(
                        //       isFirst: false,
                        //       isLast: false,
                        //       isPast: false,
                        //       eventCard: ProfileTimelineWidget(),
                        //     ),

                        //     /// end timeline
                        //     MyTimeLineTileWidget(
                        //       isFirst: false,
                        //       isLast: true,
                        //       isPast: false,
                        //       eventCard: ProfileTimelineWidget(),
                        //     ),
                        //   ],
                        // ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),

            /// Button action
            widget.boxBtnApprove
                ? widget.actionTypeStatus != 3
                    ? Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            width: 150,
                            child: ElevatedButton(
                              onPressed: () {
                                showDialog<String>(
                                  context: context,
                                  builder: (BuildContext context) =>
                                      AlertDialog(
                                    title: Text(context.t.approve),
                                    content: Text(context.t.approvedOrNot),
                                    actions: <Widget>[
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(context, 'Cancel'),
                                        child: Text(
                                          context.t.cancel,
                                          style: TextStyle(color: mainColor),
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () async {
                                          printLoggerDev("Approve");

                                          EWorkFlowThreads().approveThreads(
                                              params.toRawJson());

                                          Navigator.pop(context, 'OK');
                                          Navigator.of(context).pop();

                                          // if (res) {}
                                        },
                                        child: Text(context.t.confirm,
                                            style: TextStyle(color: mainColor)),
                                      ),
                                    ],
                                  ),
                                );
                              },

                              // onPressed: () {
                              //   // Approve
                              //   EWorkFlowThreads()
                              //       .approveThreads(params.toRawJson());
                              // },
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                    Color(0xff4CAF50)),
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                    // Change your radius here
                                    borderRadius: BorderRadius.circular(40),
                                  ),
                                ),
                              ),
                              child: Text(context.t.approve),
                            ),
                          ),
                          Flexible(
                            child: Container(
                              width: 150,
                              child: ElevatedButton(
                                onPressed: () {
                                  showDialog<String>(
                                    context: context,
                                    builder: (BuildContext context) =>
                                        AlertDialog(
                                      title: Text(context.t.notApprove),
                                      content:
                                          Text(context.t.doYouWantToDisapprove),
                                      actions: <Widget>[
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, 'Cancel'),
                                          child: Text(
                                            context.t.cancel,
                                            style: TextStyle(color: mainColor),
                                          ),
                                        ),
                                        TextButton(
                                          onPressed: () async {
                                            printLoggerDev("Not approve");

                                            EWorkFlowThreads()
                                                .notApproveThreads(
                                                    params.toRawJson());

                                            Navigator.pop(context, 'OK');
                                            Navigator.of(context).pop();
                                          },
                                          child: Text(context.t.confirm,
                                              style:
                                                  TextStyle(color: mainColor)),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                // onPressed: () {
                                //   // not approve
                                //   EWorkFlowThreads()
                                //       .notApproveThreads(params.toRawJson());
                                // },
                                style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                    Color(0xffFF0000),
                                  ),
                                  shape: MaterialStateProperty.all(
                                    RoundedRectangleBorder(
                                      // Change your radius here
                                      borderRadius: BorderRadius.circular(40),
                                    ),
                                  ),
                                ),
                                child: Text(context.t.notApprove),
                              ),
                            ),
                          )
                        ],
                      )
                    : const SizedBox()
                : const SizedBox()
          ],
        ),
      ),
    );
  }
}
