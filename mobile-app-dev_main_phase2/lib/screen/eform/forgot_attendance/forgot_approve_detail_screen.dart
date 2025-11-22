import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/common/helper/formatter_date_helper.dart';
import 'package:hi_tech_app/common/helper/general_helper.dart';
import 'package:hi_tech_app/cubit/leave_detail/leave_detail_cubit.dart';
import 'package:hi_tech_app/cubit/leave_timeline/leave_timeline_cubit.dart';
import 'package:hi_tech_app/cubit/profile/profile_cubit.dart';
import 'package:hi_tech_app/screen/task/my_timeline_tile_widget.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';
import 'package:hi_tech_app/threads/eform/eform_threads.dart';
import 'package:hi_tech_app/threads/eworkflow/eworkflow_threads.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:timeline_tile/timeline_tile.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../common/config/config_type.dart';
import '../../../cubit/eform/get_approver/cubit/get_approver_cubit.dart';
import '../../../cubit/eform/time_attendance_forms/get_forms_attendance/cubit/get_forms_time_attendance_cubit.dart';
import '../../../gen/strings.g.dart';
import '../../../models/form/get_approver/get_approver_model.dart';
import '../../../models/form/time_attendance/get_forms_time_attendance_model.dart';
import '../../../models/leave_detail_model.dart';
import '../../../models/leave_timeline_model.dart';
import '../../../models/profile_model.dart';
import '../../../models/task_home_model.dart';
import '../../../service_locator.dart';
import '../../../services/tools/fetch_api_cubit.dart';
import '../../../services/tools/fetch_eform_api_cubit.dart';
import '../../task/profile_timeline_widget.dart';
import '../../widget/approve_confirm/modal_approve_confirm_widget.dart';
import '../../widget/approver_timeline/approver_timeline_widget.dart';
import '../../widget/iconButtonBack.dart';
import '../../widget/profile_widget.dart';

class ForgotApproveDetail extends StatefulWidget {
  final bool boxBtnApprove;
  final bool screenApprove;
  final String profileImageReq;
  final String profileNameReq;
  final String profilePositionReq;
  final int actionTypeStatus;
  final int requestId;
  final String requestNo;

  const ForgotApproveDetail({
    super.key,
    required this.boxBtnApprove,
    this.screenApprove = false,
    this.profileImageReq = "",
    this.profileNameReq = "",
    this.profilePositionReq = "",
    this.actionTypeStatus = 0,
    this.requestId = 0,
    this.requestNo = "",
  });

  @override
  State<ForgotApproveDetail> createState() => _ForgotApproveDetailState();
}

class _ForgotApproveDetailState extends State<ForgotApproveDetail> {
  final TextEditingController textareaForgot = TextEditingController();

  // Get time attendance cubit
  final GetFormsTimeAttendanceCubit _GetFormsTimeAttendanceCubit =
      BlocProvider.of<GetFormsTimeAttendanceCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false);

  // Get approver cubit
  GetApproverCubit _GetApproverCubit = BlocProvider.of<GetApproverCubit>(
      NavigationService.navigatorKey.currentContext!,
      listen: false);

  // working period
  List<Map> listWorkingPeriodData = listWorkingPeriod;

  // * Items request form
  List<ItemGetForm> listRequestFormItems = [];

  // * request date
  String requestDate = "";
  String requestTime = "";
  String remark = "";

  bool textareaForgotFocus = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    printLoggerDev(
        "ForgotApproveDetail actionTypeStatus : ${widget.actionTypeStatus}");

    if (!widget.boxBtnApprove) {
      // * Clear approver
      // fetchGetApproverCubit(requestId: 0);
    }

    Future.delayed(Duration(milliseconds: 100), () async {
      // * Fetch load form request detail api
      await fetchGetFormsTimeAttendanceCubit(requestId: widget.requestId);
      if (!widget.boxBtnApprove) {
        // * Fetch approver api
        await fetchGetApproverCubit(requestId: widget.requestId);
      }

      // Get forms items detil
      GetFormsTimeAttendanceModel formItemsDetail =
          _GetFormsTimeAttendanceCubit.formItemsDetail;

      printLoggerDev("formItemsDetail : $formItemsDetail");
      setState(() {
        var requestDateHeader = formatterddMMyyyyHelper(
            formItemsDetail.requestDate ?? DateTime.now());

        var requestTimeHeader =
            formatterHHmmHelper(formItemsDetail.requestDate ?? DateTime.now());
        requestDate = "$requestDateHeader $requestTimeHeader น.";
        remark = formItemsDetail.remark ?? "-";
      });

      await setFormRequestDetailItem(formItemsDetail);
    });
  }

  // * Set form request detail item
  Future<void> setFormRequestDetailItem(
      GetFormsTimeAttendanceModel formItemsDetail) async {
    printLoggerDev(
        "setFormRequestDetailItem formItemsDetail : ${formItemsDetail.toRawJson()}");
    setState(() {
      // * Add time attendace detail
      listRequestFormItems.addAll(formItemsDetail.items ?? []);

      printLoggerDev(
          "setFormRequestDetailItem formItemsDetail listRequestFormItems : ${listRequestFormItems}");
    });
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
                        // backgroundImage: NetworkImage(employeePicture),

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
                        minRadius: 50,
                        maxRadius: 50,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage(
                            "assets/icons/default/default_picture.png"),
                      ),
                // widget.profileImageReq.isNotEmpty
                //     ? CircleAvatar(
                //         minRadius: 50,
                //         maxRadius: 50,
                //         backgroundImage: NetworkImage(
                //           widget.profileImageReq,
                //         ),
                //       )
                //     : const CircleAvatar(
                //         backgroundColor: Colors.transparent,
                //         minRadius: 50,
                //         maxRadius: 50,
                //         backgroundImage: AssetImage(
                //             "assets/icons/default/default_picture.png"),
                //       ),
              ],
            ),
          ),
          SizedBox(width: 20),
          Flexible(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Text("Name"),
                // Text(
                //   "Position",
                //   style: TextStyle(color: Color(0xffA0A0A0), fontSize: 12),
                // ),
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

  Widget _itemRequestDetail({index}) {
    // * item request detail
    ItemGetForm itemRequest = listRequestFormItems[index];
    // * วันทำงาน
    DateTime timeAttendanceDateItem =
        itemRequest.timeAttendanceDate ?? DateTime.now();
    String startDateItem = itemRequest.startTime ?? "-";
    String endTimeItem = itemRequest.endTime ?? "-";

    // * remark
    String remarkItem = itemRequest.remark ?? '-';

    // * ช่วงเวลาการทำงาน
    itemRequest.reriodType;
    List outputList = listWorkingPeriodData
        .where((o) => o['typeId'] == itemRequest.reriodType)
        .toList();
    var typeId = outputList[0]['typeId'];
    var typeName = typeId > 0 ? outputList[0]['name'] : "-";

    return Column(
      children: [
        // * วันที่เข้างาน
        _rowItemDetailWidget(
            label: context.t.workingDay,
            textValue: formatterddMMyyyyHelper(timeAttendanceDateItem)),

        // * เวลาเข้างาน
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 200,
              child: _rowItemDetailWidget(
                  label: context.t.attendance, textValue: startDateItem),
            ),
          ],
        ),

        // * เวลาออกงาน
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: 200,
              child: _rowItemDetailWidget(
                  label: context.t.timeOffWork, textValue: endTimeItem),
            ),
          ],
        ),

        // * ช่วงเวลาทำงาน
        _rowItemDetailWidget(
            label: context.t.workingRange, textValue: typeName),

        // * Remark
        _rowItemDetailWidget(label: context.t.remark, textValue: remarkItem),
        SizedBox(height: 5),
        const Divider(color: Colors.black54),
      ],
    );
  }

  //*Profile and detail.
  Widget profileDetailWidget() {
    return Container(
      height: widget.boxBtnApprove ? 400.0 : 300,
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffC4DCFF)),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 16.0),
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

            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(top: 10),
                child: SingleChildScrollView(
                  physics: ScrollPhysics(),
                  scrollDirection: Axis.vertical,
                  child: Container(
                    // height: 200,
                    // height: MediaQuery.of(context).size.height / 3,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        /// Request header
                        Text(
                          context.t.requestHeader,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                        Column(
                          children: [
                            _rowItemDetailWidget(
                                label: context.t.requestDate,
                                textValue: requestDate),
                            _rowItemDetailWidget(
                                label: context.t.remark, textValue: remark),
                          ],
                        ),

                        // * Request detail
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10.0),
                              child: Text(
                                context.t.requestDetail,
                                style: const TextStyle(
                                    fontWeight: FontWeight.bold),
                              ),
                            ),

                            // * ถ้าไม่มีค่าให้แสดงค่าว่าง
                            if (listRequestFormItems.isEmpty) ...[
                              Column(
                                children: [
                                  const SizedBox(height: 10),
                                  // * วันที่เข้างาน
                                  _rowItemDetailWidget(
                                      label: context.t.workingDay,
                                      textValue: ""),

                                  // * เวลาเข้างาน
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: 200,
                                        child: _rowItemDetailWidget(
                                            label: context.t.attendance,
                                            textValue: ""),
                                      ),
                                    ],
                                  ),

                                  // * เวลาออกงาน
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      SizedBox(
                                        width: 200,
                                        child: _rowItemDetailWidget(
                                            label: context.t.timeOffWork,
                                            textValue: ""),
                                      ),
                                    ],
                                  ),

                                  // * ช่วงเวลาทำงาน
                                  _rowItemDetailWidget(
                                      label: context.t.workingRange,
                                      textValue: ""),

                                  // * Remark
                                  _rowItemDetailWidget(
                                      label: context.t.remark, textValue: ""),
                                  SizedBox(height: 5),
                                  const Divider(color: Colors.black54),
                                ],
                              )
                            ],
                            // Text("${widget.requestId ?? 0}"),
                            // * ถ้ามีค่าให้แสดงข้อมูล
                            ListView.builder(
                                padding: const EdgeInsets.fromLTRB(
                                    0.0, 10.0, 0.0, 0.0),
                                itemCount: listRequestFormItems.length,
                                shrinkWrap: true,
                                physics: const ScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return _itemRequestDetail(index: index);
                                }),
                            // _itemRequestDetail(index: 0),
                            // _itemRequestDetail(),
                            // _itemRequestDetail(),
                            // _itemRequestDetail(),
                            // _itemRequestDetail(),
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
    );
  }

  // * Approver Timeline
  Widget approverTimelineWidget() {
    return Container(
      margin: EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffC4DCFF)),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: Text(
                context.t.approval,
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),

            // * Approver Timeline
            Flexible(
              child: BlocBuilder<GetApproverCubit, GetApproverState>(
                builder: (context, state) {
                  // * กำลังโหลดข้อมูล
                  if (state is GetApproverLoading) {
                    return Center(
                      child: loadingIndicator(),
                    );
                  }

                  // * โหลดข้อมูลเสร็จ
                  if (state is GetApproverLoadData) {
                    GetApproverModel itemsModel = state.items;
                    List<ItemApprover> itemApprover = itemsModel.items ?? [];

                    // printLoggerDev(
                    //     "itemApprover :${itemApprover} itemsModel : ${itemsModel.items} ");
                    return ListView.builder(
                        itemCount: itemApprover.length,
                        itemBuilder: (BuildContext context, int index) {
                          ItemApprover itemProfile = itemApprover[index];
                          printLoggerDev(
                              "itemProfile itemProfile:${itemProfile.toJson()} ");
                          bool isFirst = false;
                          bool isLast = false;
                          bool isPast = false;

                          if (index == 0) {
                            isFirst = true;
                            isPast = true;
                          }
                          if (index == (itemApprover.length - 1)) {
                            isFirst = false;
                            isLast = true;
                            isPast = false;
                          }

                          if (itemApprover.length == 1) {
                            isFirst = true;
                            isLast = true;
                            isPast = true;
                          }
                          // return Text("DaTA");
                          return Container(
                            margin: const EdgeInsets.symmetric(vertical: 2),
                            child: MyTimeLineTileWidget(
                              isFirst: isFirst,
                              isLast: isLast,
                              isPast: isPast,
                              eventCard: ApproverTimelineWidget(
                                itemProfile: itemProfile,
                              ),
                            ),
                          );
                        });
                  }
                  return Center(
                    child: Text(context.t.dataNotFound),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  // * button group
  // * Approve | Not Approve | Reject
  Widget buttonGropWidget() {
    return SizedBox(
      height: 60.0,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // * Approve
          Container(
            width: 100,
            child: ElevatedButton(
              onPressed: () {
                // * Confirm pincode and signature

                // if (textareaForgot.text.isNotEmpty) {
                  // * Alert normal
                  showDialog<String>(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title: Text(context.t.approve),
                      content: Text(context.t.approvedOrNot),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.pop(context, 'Cancel'),
                          child: Text(
                            context.t.cancel,
                            style: TextStyle(color: mainColor),
                          ),
                        ),
                        TextButton(
                          onPressed: () async {
                            printLoggerDev("Approve");

                            var params = {
                              "requestId": widget.requestId,
                              "remark": textareaForgot.text,
                              "complainsRemark": textareaForgot.text
                            };

                            // * Approve api
                            EFormThreads()
                                .eformApproveThreads(params: params)
                                .then((value) async {
                              // * Load task forgot time attendance
                              await fetchSearchSelfTaskCubit(
                                  firstLoad: true, taskType: 4);

                              Future.delayed(const Duration(milliseconds: 500));
                              Navigator.pop(context, 'OK');
                              Navigator.of(context).pop();
                            });
                          },
                          child: Text(context.t.confirm,
                              style: TextStyle(color: mainColor)),
                        ),
                      ],
                    ),
                  );
                // } else {
                //   printLoggerDev("value");
                //   setState(() {
                //     textareaForgotFocus = true;
                //   });
                // }
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Color(0xff4CAF50)),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    // Change your radius here
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
              ),
              child: Text(
                context.t.approve,
                style: TextStyle(
                  fontSize: 12.0,
                ),
              ),
            ),
          ),

          // * Not approve
          Flexible(
            child: Container(
              width: 150,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: ElevatedButton(
                  onPressed: () {
                    if (textareaForgot.text.isNotEmpty) {
                      showDialog<String>(
                        context: context,
                        builder: (BuildContext context) => AlertDialog(
                          title: Text(context.t.notApprove),
                          content: Text(context.t.doYouWantToSaveIt),
                          actions: <Widget>[
                            TextButton(
                              onPressed: () => Navigator.pop(context, 'Cancel'),
                              child: Text(
                                context.t.cancel,
                                style: const TextStyle(color: mainColor),
                              ),
                            ),
                            TextButton(
                              onPressed: () async {
                                printLoggerDev("Not approve");

                                var params = {
                                  "requestId": widget.requestId,
                                  "remark": textareaForgot.text,
                                  "complainsRemark": textareaForgot.text
                                };
                                // * Not approve api
                                EFormThreads()
                                    .eformNotApproveThreads(params: params)
                                    .then((value) async {
                                  // * Load task forgot time attendance
                                  await fetchSearchSelfTaskCubit(
                                      firstLoad: true, taskType: 4);
                                  Future.delayed(
                                      const Duration(milliseconds: 500));
                                  Navigator.pop(context, 'OK');
                                  Navigator.of(context).pop();
                                });
                              },
                              child: Text(context.t.confirm,
                                  style: const TextStyle(color: mainColor)),
                            ),
                          ],
                        ),
                      );
                    } else {
                      printLoggerDev("value");
                      setState(() {
                        textareaForgotFocus = true;
                      });
                    }
                  },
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
                  child: Text(
                    context.t.notApprove,
                    style: TextStyle(
                      fontSize: 12.0,
                    ),
                  ),
                ),
              ),
            ),
          ),

          // * Reject
          Container(
            width: 100,
            child: ElevatedButton(
              onPressed: () {
                if (textareaForgot.text.isNotEmpty) {
                  showDialog<String>(
                    context: context,
                    builder: (BuildContext context) => AlertDialog(
                      title: Text(context.t.reject),
                      content: Text(context.t.doYouWantToSendItBack),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () => Navigator.pop(context, 'Cancel'),
                          child: Text(
                            context.t.cancel,
                            style: TextStyle(color: mainColor),
                          ),
                        ),
                        TextButton(
                          onPressed: () async {
                            printLoggerDev("Approve");

                            var params = {
                              "requestId": widget.requestId,
                              "remark": textareaForgot.text,
                              "complainsRemark": textareaForgot.text
                            };
                            // * Not approve api
                            EFormThreads()
                                .eformRejectThreads(params: params)
                                .then((value) async {
                              // * Load task forgot time attendance
                              await fetchSearchSelfTaskCubit(
                                  firstLoad: true, taskType: 4);
                              Future.delayed(const Duration(milliseconds: 500));
                              Navigator.pop(context, 'OK');
                              Navigator.of(context).pop();
                            });

                            // if (res) {}
                          },
                          child: Text(context.t.confirm,
                              style: TextStyle(color: mainColor)),
                        ),
                      ],
                    ),
                  );
                } else {
                  printLoggerDev("value");
                  setState(() {
                    textareaForgotFocus = true;
                  });
                }
              },
              style: ButtonStyle(
                backgroundColor: MaterialStateProperty.all(Color(0xffFFC35A)),
                shape: MaterialStateProperty.all(
                  RoundedRectangleBorder(
                    // Change your radius here
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),
              ),
              child: Text(
                context.t.reject,
                style: TextStyle(
                  fontSize: 12.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // * remark widget
  Widget remarkWidget() {
    return SizedBox(
      height: 160.0,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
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
                  enabledBorder: OutlineInputBorder(
                    borderSide: textareaForgotFocus
                        ? const BorderSide(width: 3, color: mainColor)
                        : const BorderSide(
                            width: 1, color: Color(0xffD6D6D6)), //<-- SEE HERE
                  ),
                  border: const OutlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Color(0xffD6D6D6)),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          leading: iconButtonBack(context),
          flexibleSpace: const Image(
            image: AssetImage('assets/images/header_big.png'),
            fit: BoxFit.cover,
          ),
          title: widget.boxBtnApprove
              ? Text(
                  context.t.approval,
                  style: const TextStyle(fontSize: 14.0),
                )
              : Column(
                  children: [
                    Text(
                      context.t.forgotAttendanceDetail,
                      style: const TextStyle(fontSize: 14.0),
                    ),
                    Text(
                      widget.requestNo,
                      style: const TextStyle(fontSize: 10.0),
                    ),
                  ],
                ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
          elevation: 0.0,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: widget.boxBtnApprove
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            //*Profile and detail.
                            profileDetailWidget(),

                            /// Remark
                            widget.actionTypeStatus != 3
                                ? remarkWidget()
                                : const SizedBox(),
                          ],
                        ),
                      ),
                    ),

                    /// Button action
                    widget.actionTypeStatus != 3
                        ? buttonGropWidget()
                        : const SizedBox()
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    //*Profile and detail.
                    profileDetailWidget(),

                    // * Approver Timeline
                    Expanded(
                      child: approverTimelineWidget(),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}
