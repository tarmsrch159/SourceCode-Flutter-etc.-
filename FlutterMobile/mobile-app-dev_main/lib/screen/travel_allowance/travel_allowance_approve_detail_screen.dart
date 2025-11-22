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
import '../widget/iconButtonBack.dart';
import '../widget/profile_widget.dart';

class TravelAllowanceApproveDetailScreen extends StatefulWidget {
  final bool boxBtnApprove;
  final Params params;
  final bool screenApprove;
  final String profileImageReq;
  final String profileNameReq;
  final String profilePositionReq;
  final int actionTypeStatus;
  const TravelAllowanceApproveDetailScreen({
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
  State<TravelAllowanceApproveDetailScreen> createState() =>
      _TravelAllowanceApproveDetailScreenState();
}

class _TravelAllowanceApproveDetailScreenState
    extends State<TravelAllowanceApproveDetailScreen> {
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
        "TravelAllowanceApproveDetailScreen actionTypeStatus : ${widget.actionTypeStatus}");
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

  Widget _columnItemDetailWidget({label = '', textValue = ''}) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Profile
          SizedBox(
              child: Text(
            label,
            style: TextStyle(color: mainColor, fontSize: 12),
          )),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                textValue,
                style: TextStyle(fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _itemRequestDetail() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.0),
      padding: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        border: Border.all(color: mainColor),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: Column(
        children: [
          // * วันที่ไปและกลับ
          _rowItemDetailWidget(
              label: "วันที่ไปและกลับ", textValue: "23/09/2022 - 24/09/2022"),

          // * จำนวนวัน
          _rowItemDetailWidget(label: "จำนวนวัน", textValue: "8 วัน"),

          // * ค่าเบี้ยเลี้ยง/วัน
          _rowItemDetailWidget(
              label: "ค่าเบี้ยเลี้ยง/วัน", textValue: "30 บาท"),

          // * สถานที่ไปทำงาน
          _rowItemDetailWidget(
              label: "สถานที่ไปทำงาน",
              textValue:
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry."),

          // *  รายการ
          _rowItemDetailWidget(label: "รายการ", textValue: "ค่ราเบี้ยเลี้ยง"),

          // * วัตถุประสงค์ในการเดินทาง
          _rowItemDetailWidget(
              label: "วัตถุประสงค์ในการเดินทาง",
              textValue:
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry."),

          // * remark
          _rowItemDetailWidget(
              label: context.t.remark,
              textValue:
                  "Lorem Ipsum is simply dummy text of the printing and typesetting industry."),
          // SizedBox(height: 5),
          // const Divider(color: Colors.black54),
        ],
      ),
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
                    "ใบเบิกค่าเดินทาง",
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
                child: Column(
                  children: [
                    SizedBox(
                      height: 700.0,
                      child: Column(
                        children: [
                          // Title header
                          Container(
                            decoration: BoxDecoration(
                              border: Border.all(color: Color(0xffC4DCFF)),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(5.0)),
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
                                  Container(
                                    height: MediaQuery.of(context).size.height /
                                        2.5,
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
                                            // List Reuest
                                            BlocBuilder<LeaveDetailCubit,
                                                LeaveDetailState>(
                                              builder: (context, state) {
                                                // if (state is LeaveDetailLoading) {
                                                //   return Center(
                                                //     child: loadingIndicator(),
                                                //   );
                                                // }
                                                if (state
                                                    is LeaveDetailLoaded) {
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

                                                  return Container(
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .start,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        // _rowItemDetailWidget(
                                                        //     label: context
                                                        //         .t.requestDate,
                                                        //     textValue:
                                                        //         _createDate),
                                                        _rowItemDetailWidget(
                                                            label:
                                                                "วันที่ร้องขอ",
                                                            textValue:
                                                                "23/09/2023 9:00"),
                                                        const SizedBox(
                                                            height: 10),
                                                        // _columnItemDetailWidget(
                                                        //     label: "สถานที่ไป",
                                                        //     textValue:
                                                        //         "Lorem Ipsum is simply dummy text of the printing and typesetting industry."),
                                                      ],
                                                    ),
                                                  );
                                                }

                                                return Column(
                                                  children: [
                                                    _rowItemDetailWidget(
                                                        label: context
                                                            .t.requestDate,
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
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 10),

                          // Remark || Timeline.
                          widget.boxBtnApprove
                              ? // Remark
                              Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 6),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${context.t.remark}',
                                      ),
                                      TextField(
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
                                    ],
                                  ),
                                )

                              // Timeline
                              : Expanded(
                                  child: Container(
                                    decoration: BoxDecoration(
                                      border:
                                          Border.all(color: Color(0xffC4DCFF)),
                                      borderRadius: BorderRadius.all(
                                          Radius.circular(5.0)),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 20.0, vertical: 10),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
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
                                            child: BlocBuilder<
                                                LeaveTimelineCubit,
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
                                                if (state
                                                    is LeaveTimelineLoaded) {
                                                  LeaveTimelineModel?
                                                      itemsModel = state.items;
                                                  List<LeaveTimelineItem>
                                                      itemsTimelineItem =
                                                      itemsModel!.items;
                                                  return Container(
                                                    child: ListView.builder(
                                                        itemCount:
                                                            itemsTimelineItem
                                                                .length,
                                                        itemBuilder:
                                                            (BuildContext
                                                                    context,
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
                                                                    vertical:
                                                                        2),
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
                                                  child: Text(
                                                      context.t.dataNotFound),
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
                  ],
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
