import 'dart:io';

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
import '../task/profile_timeline_widget.dart';
import '../widget/approve_confirm/modal_approve_confirm_widget.dart';
import '../widget/iconButtonBack.dart';
import '../widget/profile_widget.dart';

class ForgotApproveDetail extends StatefulWidget {
  final bool boxBtnApprove;
  final Params params;
  final bool screenApprove;
  final String profileImageReq;
  final String profileNameReq;
  final String profilePositionReq;
  final int actionTypeStatus;
  const ForgotApproveDetail({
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
  State<ForgotApproveDetail> createState() => _ForgotApproveDetailState();
}

class _ForgotApproveDetailState extends State<ForgotApproveDetail> {
  late Params params;
  final TextEditingController textareaForgot = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    params = widget.params;
    printLoggerDev("ApproveDetail params : ${params}");

    printLoggerDev("ApproveDetail params toRawJson : ${params.toRawJson()}");
    printLoggerDev(
        "ForgotApproveDetail actionTypeStatus : ${widget.actionTypeStatus}");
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
                        backgroundImage: NetworkImage(
                          widget.profileImageReq,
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
                Text("Name"),
                Text(
                  "Position",
                  style: TextStyle(color: Color(0xffA0A0A0), fontSize: 12),
                ),
                // Text(widget.profileNameReq),
                // Text(
                //   widget.profilePositionReq,
                //   style: TextStyle(color: Color(0xffA0A0A0), fontSize: 12),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _rowItemDetailWidget({label = '', textValue = ''}) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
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

  Widget _itemRequestDetail() {
    return Column(
      children: [
        // * วันที่เข้างาน
        _rowItemDetailWidget(label: "วันที่ทำงาน", textValue: "23/09/2022"),

        // * เวลาเข้างาน
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 200,
              child:
                  _rowItemDetailWidget(label: "เวลาเข้างาน", textValue: "8.00"),
            ),
          ],
        ),

        // * เวลาออกงาน
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 200,
              child:
                  _rowItemDetailWidget(label: "เวลาออกงาน", textValue: "17.00"),
            ),
          ],
        ),
        // * ช่วงเวลาทำงาน
        _rowItemDetailWidget(label: "ช่วงการทำงาน", textValue: "เวลาปกติ"),
        _rowItemDetailWidget(
            label: context.t.remark,
            textValue:
                "Lorem Ipsum is simply dummy text of the printing and typesetting industry."),
        SizedBox(height: 5),
        const Divider(color: Colors.black54),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: iconButtonBack(context),
        flexibleSpace: const Image(
          image: AssetImage('assets/images/header_big.png'),
          fit: BoxFit.cover,
        ),
        title: widget.boxBtnApprove
            ? Text(
                context.t.approval,
                style: TextStyle(fontSize: 14.0),
              )
            : Column(
                children: [
                  Text(
                    "รายละเอียดใบลืมรูดบัตร",
                    style: TextStyle(fontSize: 14.0),
                  ),
                  Text(
                    "code-222",
                    style: TextStyle(fontSize: 10.0),
                  ),
                ],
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
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  height: 600.0,
                  child: Column(
                    children: [
                      Container(
                        height: widget.screenApprove ? 400.0 : 300.0,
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
                                padding: widget.screenApprove
                                    ? const EdgeInsets.only(top: 20)
                                    : const EdgeInsets.only(top: 0),
                                child: widget.screenApprove
                                    ? _rowProfileRequestWidget()
                                    : SizedBox(),
                                // :  _rowProfileWidget(),
                              ),

                              SizedBox(height: 10),
                              Expanded(
                                child: Container(
                                  height:
                                      MediaQuery.of(context).size.height / 2.5,
                                  child: SingleChildScrollView(
                                    physics: ScrollPhysics(),
                                    scrollDirection: Axis.vertical,
                                    child: Container(
                                      // height: 200,
                                      // height: MediaQuery.of(context).size.height / 3,
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          /// Request header
                                          Text(
                                            "Reuest Header",
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold),
                                          ),

                                          // List Reuest
                                          BlocBuilder<LeaveDetailCubit,
                                              LeaveDetailState>(
                                            builder: (context, state) {
                                              // if (state is LeaveDetailLoading) {
                                              //   return Center(
                                              //     child: loadingIndicator(),
                                              //   );
                                              // }
                                              if (state is LeaveDetailLoaded) {
                                                LeaveDetailModel? itemModel =
                                                    state.item;
                                                LeaveDetailItem itemDetail =
                                                    itemModel!.item;
                                                DateTime createDate =
                                                    itemDetail.createDate;
                                                DateTime startDate =
                                                    itemDetail.startDate;
                                                DateTime endDate =
                                                    itemDetail.endDate;

                                                final DateFormat
                                                    formatterCreateDateTime =
                                                    DateFormat(
                                                        'dd/MM/yyyy HH:mm:ss');

                                                final DateFormat
                                                    formatterLeaveDateTime =
                                                    DateFormat('dd/MM/yyyy');

                                                String _createDate =
                                                    formatterCreateDateTime
                                                        .format(createDate);

                                                String _startDate =
                                                    formatterLeaveDateTime
                                                        .format(startDate);
                                                String _endDate =
                                                    formatterLeaveDateTime
                                                        .format(endDate);
                                                String leaveDate =
                                                    "${_startDate} ${context.t.to} $_endDate";

                                                String leaveFormat =
                                                    itemDetail.subject;
                                                String leaveTpye =
                                                    itemDetail.leaveTypeName;
                                                String remark =
                                                    itemDetail.remark;
                                                String fileName =
                                                    itemDetail.file ?? "";

                                                var imageFileName =
                                                    "assets/icons/default/default_file.png";

                                                // .jpg
                                                if (fileName.contains("jpg")) {
                                                  imageFileName =
                                                      "assets/icons/default/jpg.png";
                                                }

                                                // .png
                                                if (fileName.contains("png")) {
                                                  imageFileName =
                                                      "assets/icons/default/png.png";
                                                }

                                                // pdf
                                                if (fileName.contains("pdf")) {
                                                  imageFileName =
                                                      "assets/icons/default/pdf1.png";
                                                }

                                                // excel
                                                if (fileName.contains("xlsx") ||
                                                    fileName.contains("xls")) {
                                                  imageFileName =
                                                      "assets/icons/default/excel.png";
                                                }

                                                // excel
                                                if (fileName.contains("doc") ||
                                                    fileName.contains("docx")) {
                                                  imageFileName =
                                                      "assets/icons/default/word.png";
                                                }
                                                return Column(
                                                  children: [
                                                    _rowItemDetailWidget(
                                                        label: context
                                                            .t.requestDate,
                                                        textValue: _createDate),
                                                    _rowItemDetailWidget(
                                                        label: context.t.remark,
                                                        textValue:
                                                            "Lorem Ipsum is simply dummy text of the printing and typesetting industry."),

                                                    const SizedBox(height: 10),

                                                    /// File.
                                                    fileName.isNotEmpty
                                                        ? Row(
                                                            children: [
                                                              SizedBox(
                                                                width: 100,
                                                                child: Align(
                                                                  alignment:
                                                                      Alignment
                                                                          .centerLeft,
                                                                  child: Image(
                                                                    image: AssetImage(
                                                                        imageFileName),
                                                                    color: null,
                                                                    fit: BoxFit
                                                                        .scaleDown,
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                  ),
                                                                ),
                                                              ),
                                                              SizedBox(
                                                                  width: 20),
                                                              InkWell(
                                                                onTap:
                                                                    () async {
                                                                  // var url =
                                                                  //     "https://api.hotfix.pmds.hitech.uniga.app/api/v1/mobile/file/donwload?EmployeeId=2008898354&LeaveTypeId=0&StartDate=2023-12-08%2000:00:00&EndDate=2023-12-08";
                                                                  var url =
                                                                      fileName;
                                                                  if (!await launchUrl(
                                                                    Uri.parse(
                                                                        url),
                                                                    mode: LaunchMode
                                                                        .inAppBrowserView,
                                                                  )) {
                                                                    throw Exception(
                                                                        'Could not launch $url');
                                                                  }
                                                                },
                                                                child: Text(
                                                                  context.t
                                                                      .downloadDocument,
                                                                  style: const TextStyle(
                                                                      fontSize:
                                                                          12),
                                                                ),
                                                              )
                                                            ],
                                                          )
                                                        : SizedBox()
                                                  ],
                                                );
                                              }

                                              return Column(
                                                children: [
                                                  _rowItemDetailWidget(
                                                      label:
                                                          context.t.requestDate,
                                                      textValue: "-"),
                                                  _rowItemDetailWidget(
                                                      label: context.t.remark,
                                                      textValue: "-"),
                                                ],
                                              );
                                            },
                                          ),

                                          /// Request detail
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.start,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                "Reuest Detail",
                                                style: TextStyle(
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              _itemRequestDetail(),
                                              _itemRequestDetail(),
                                              _itemRequestDetail(),
                                              _itemRequestDetail(),
                                              _itemRequestDetail(),
                                              //
                                            ],
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      SizedBox(height: 10),

                      /// Timeline.
                      widget.boxBtnApprove
                          ? // Remark
                          Expanded(
                              child: Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 6),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${context.t.remark}',
                                    ),
                                    Expanded(
                                      child: TextField(
                                        controller: textareaForgot,
                                        keyboardType: TextInputType.multiline,
                                        maxLength: null,
                                        maxLines: 4,
                                        decoration: InputDecoration(
                                          border: OutlineInputBorder(
                                            borderSide: BorderSide(
                                                width: 1,
                                                color: Color(0xffD6D6D6)),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  border: Border.all(color: Color(0xffC4DCFF)),
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(5.0)),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20.0, vertical: 10),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 10),
                                        child: Text(
                                          context.t.approval,
                                          style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      Flexible(
                                        child: BlocBuilder<LeaveTimelineCubit,
                                            LeaveTimelineState>(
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
                                              LeaveTimelineModel? itemsModel =
                                                  state.items;
                                              List<LeaveTimelineItem>
                                                  itemsTimelineItem =
                                                  itemsModel!.items;
                                              return Container(
                                                child: ListView.builder(
                                                    itemCount: itemsTimelineItem
                                                        .length,
                                                    itemBuilder:
                                                        (BuildContext context,
                                                            int index) {
                                                      LeaveTimelineItem
                                                          itemProfile =
                                                          itemsTimelineItem[
                                                              index];

                                                      bool isFirst = false;
                                                      bool isLast = false;
                                                      bool isPast = false;

                                                      if (index == 0) {
                                                        isFirst = true;
                                                        isPast = true;
                                                      }
                                                      if (index ==
                                                          (itemsTimelineItem
                                                                  .length -
                                                              1)) {
                                                        isFirst = false;
                                                        isLast = true;
                                                        isPast = false;
                                                      }

                                                      if (itemsTimelineItem
                                                              .length ==
                                                          1) {
                                                        isFirst = true;
                                                        isLast = true;
                                                        isPast = true;
                                                      }

                                                      return Container(
                                                        margin: EdgeInsets
                                                            .symmetric(
                                                                vertical: 2),
                                                        child:
                                                            MyTimeLineTileWidget(
                                                          isFirst: isFirst,
                                                          isLast: isLast,
                                                          isPast: isPast,
                                                          eventCard:
                                                              ProfileTimelineWidget(
                                                            itemProfile:
                                                                itemProfile,
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                              );
                                            }
                                            return Center(
                                              child:
                                                  Text(context.t.dataNotFound),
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
                            width: 100,
                            child: ElevatedButton(
                              onPressed: () {
                                showModalBottomSheet<void>(
                                  context: context,
                                  isScrollControlled: true,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(30),
                                    ),
                                  ),
                                  clipBehavior: Clip.antiAliasWithSaveLayer,
                                  builder: (BuildContext context) {
                                    return ModalApproveConfirmWidget();
                                  },
                                );
                                // showDialog<String>(
                                //   context: context,
                                //   builder: (BuildContext context) =>
                                //       AlertDialog(
                                //     title: Text(context.t.approve),
                                //     content: Text(context.t.approvedOrNot),
                                //     actions: <Widget>[
                                //       TextButton(
                                //         onPressed: () =>
                                //             Navigator.pop(context, 'Cancel'),
                                //         child: Text(
                                //           context.t.cancel,
                                //           style: TextStyle(color: mainColor),
                                //         ),
                                //       ),
                                //       TextButton(
                                //         onPressed: () async {
                                //           printLoggerDev("Approve");

                                //           EWorkFlowThreads().approveThreads(
                                //               params.toRawJson());

                                //           Navigator.pop(context, 'OK');
                                //           Navigator.of(context).pop();

                                //           // if (res) {}
                                //         },
                                //         child: Text(context.t.confirm,
                                //             style: TextStyle(color: mainColor)),
                                //       ),
                                //     ],
                                //   ),
                                // );
                              },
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
                                      title: const Text('ไม่อนุมัติ'),
                                      content: const Text(
                                          'ต้องการไม่อนุมัติหรือไม่'),
                                      actions: <Widget>[
                                        TextButton(
                                          onPressed: () =>
                                              Navigator.pop(context, 'Cancel'),
                                          child: const Text(
                                            'ยกเลิก',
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
                                          child: const Text('ยืนยัน',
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
                          ),
                          Container(
                            width: 100,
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
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                    Color.fromARGB(255, 255, 142, 28)),
                                shape: MaterialStateProperty.all(
                                  RoundedRectangleBorder(
                                    // Change your radius here
                                    borderRadius: BorderRadius.circular(40),
                                  ),
                                ),
                              ),
                              child: Text("Reject"),
                            ),
                          ),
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
