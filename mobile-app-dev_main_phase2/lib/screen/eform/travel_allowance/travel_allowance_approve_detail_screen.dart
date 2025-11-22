import 'dart:io';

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
import 'package:hi_tech_app/threads/eworkflow/eworkflow_threads.dart';
import 'package:intl/intl.dart';
import 'package:path_provider/path_provider.dart';
import 'package:timeline_tile/timeline_tile.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../cubit/eform/get_approver/cubit/get_approver_cubit.dart';
import '../../../cubit/eform/travel_allowance_forms/get_forms_travel_allowance/cubit/get_forms_travel_allowance_cubit.dart';
import '../../../gen/strings.g.dart';
import '../../../models/form/get_approver/get_approver_model.dart';
import '../../../models/form/travel_allowance/get_forms_travel_allowance_model.dart';
import '../../../models/leave_detail_model.dart';
import '../../../models/leave_timeline_model.dart';
import '../../../models/profile_model.dart';
import '../../../models/task_home_model.dart';
import '../../../service_locator.dart';
import '../../../services/tools/fetch_api_cubit.dart';
import '../../../services/tools/fetch_eform_api_cubit.dart';
import '../../../threads/eform/eform_threads.dart';
import '../../task/profile_timeline_widget.dart';
import '../../widget/approver_timeline/approver_timeline_widget.dart';
import '../../widget/iconButtonBack.dart';
import '../../widget/profile_widget.dart';

class TravelAllowanceApproveDetailScreen extends StatefulWidget {
  final bool boxBtnApprove;
  final bool screenApprove;
  final String profileImageReq;
  final String profileNameReq;
  final String profilePositionReq;
  final int actionTypeStatus;
  final int requestId;
  final String requestNo;

  const TravelAllowanceApproveDetailScreen({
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
  State<TravelAllowanceApproveDetailScreen> createState() =>
      _TravelAllowanceApproveDetailScreenState();
}

class _TravelAllowanceApproveDetailScreenState
    extends State<TravelAllowanceApproveDetailScreen> {
  final TextEditingController textareaRemark = TextEditingController();

  // *  From travel allowance
  final GetFormsTravelAllowanceCubit _GetFormsTravelAllowanceCubit =
      BlocProvider.of<GetFormsTravelAllowanceCubit>(
          NavigationService.navigatorKey.currentContext!,
          listen: false);

  // * Approver cubit of Timeline
  GetApproverCubit _GetApproverCubit = BlocProvider.of<GetApproverCubit>(
      NavigationService.navigatorKey.currentContext!,
      listen: false);

  // * Items request form
  List<ItemTravelGetForm> listRequestFormItems = [];

  // * request date
  String requestDate = "";

  bool textareaRemarkFocus = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    // * Clear approver
    // fetchGetApproverCubit(requestId: 0);

    Future.delayed(Duration(milliseconds: 100), () async {
      // * Fetch load form request detail
      await fetchGetFormsTravelAllowanceCubit(requestId: widget.requestId);

      // * Fetch approver api
      await fetchGetApproverCubit(requestId: widget.requestId);

      // Get forms items detil
      GetFormsTravelAllowanceModel formItemsDetail =
          _GetFormsTravelAllowanceCubit.formItemsDetail;

      setState(() {
        var requestDateHeader = formatterddMMyyyyHelper(
            formItemsDetail.requestDate ?? DateTime.now());

        // var requestTimeHeader =
        //     formatterHHmmHelper(formItemsDetail.requestDate ?? DateTime.now());
        requestDate = requestDateHeader;
        // remark = formItemsDetail.remark ?? "-";
      });

      await setFormRequestDetailItem(formItemsDetail);
    });
  }

  // * Set form request detail item
  Future<void> setFormRequestDetailItem(
      GetFormsTravelAllowanceModel formItemsDetail) async {
    // printLoggerDev(
    //     "setFormRequestDetailItem formItemsDetail : ${formItemsDetail.toRawJson()}");
    setState(() {
      // * Add time attendace detail
      listRequestFormItems.addAll(formItemsDetail.items ?? []);

      // printLoggerDev(
      //     "setFormRequestDetailItem formItemsDetail listRequestFormItems : ${listRequestFormItems}");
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
      margin: EdgeInsets.only(top: 5),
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

  Widget _itemRequestDetail({index}) {
    // * item request detail
    ItemTravelGetForm itemRequest = listRequestFormItems[index];

    // * วันไป
    DateTime? departureDate = itemRequest.departureDate;
    String departureDateTxt =
        departureDate != null ? formatterddMMyyyyHelper(departureDate) : "";

    // * วันกลับ
    DateTime? returnDate = itemRequest.returnDate;
    String returnDdateTxt =
        returnDate != null ? formatterddMMyyyyHelper(returnDate) : "";

    String dateTxt = "$departureDateTxt - $returnDdateTxt";

    // * จำนวนวัน
    var days = itemRequest.days;
    var daysText = "$days ${context.t.days}";

    // * ค่าเบี้ยเลี้ยง
    var allowance = itemRequest.allowance ?? 0;
    var allowanceFixed = allowance.toStringAsFixed(2);
    var total = itemRequest.total.toString();
    var sequenceText = itemRequest.sequence.toString();

    var totalText = "$total ${context.t.baht}";
    var allowanceText = "$allowanceFixed ${context.t.baht}";

    // * สถานที่ไปทำงาน
    var locationName = itemRequest.location ?? "";

    // * วัตถุประสงค์ในการเดินทาง
    var subjectText = itemRequest.subject ?? "";
    var purposeText = itemRequest.purpose ?? "";

    // * หมายเหตุ
    var remarkText = itemRequest.remark ?? "";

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
              label: context.t.dateOfDepartureAndReturn, textValue: dateTxt),

          // * จำนวนวัน
          _rowItemDetailWidget(
              label: context.t.numberOfDays, textValue: daysText),

          // * ค่าเบี้ยเลี้ยง/วัน
          _rowItemDetailWidget(
              label: context.t.allowanceDay, textValue: allowanceText),

          // * สถานที่ไปทำงาน
          _rowItemDetailWidget(
              label: context.t.placeToWork, textValue: locationName),

          // *  รายการ
          _rowItemDetailWidget(
              label: context.t.listText, textValue: subjectText),

          // * วัตถุประสงค์ในการเดินทาง
          _rowItemDetailWidget(
              label: context.t.purposeOfTravel, textValue: purposeText),

          // * remark
          _rowItemDetailWidget(label: context.t.remark, textValue: remarkText),
          // SizedBox(height: 5),
          // const Divider(color: Colors.black54),
        ],
      ),
    );
  }

  Widget profileDetailWidget() {
    return Container(
      height: widget.boxBtnApprove ? 400.0 : 300,
      decoration: BoxDecoration(
        border: Border.all(color: Color(0xffC4DCFF)),
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 16.0, right: 16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // * Profile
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
                padding: const EdgeInsets.symmetric(vertical: 10.0),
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
                        // List Reuest
                        Column(
                          children: [
                            _rowItemDetailWidget(
                                label: context.t.requestDate,
                                textValue: requestDate),
                          ],
                        ),

                        /// Request detail
                        Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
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

  Widget remarkWidget() {
    return SizedBox(
      height: 170.0,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${context.t.remark}',
            ),
            TextField(
              controller: textareaRemark,
              keyboardType: TextInputType.multiline,
              maxLength: null,
              maxLines: 4,
              decoration: InputDecoration(
                enabledBorder: OutlineInputBorder(
                  borderSide: textareaRemarkFocus
                      ? const BorderSide(width: 3, color: mainColor)
                      : const BorderSide(
                          width: 1, color: Color(0xffD6D6D6)), //<-- SEE HERE
                ),
                border: const OutlineInputBorder(
                  borderSide: BorderSide(width: 1, color: Color(0xffD6D6D6)),
                ),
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
                // if (textareaRemark.text.isNotEmpty) {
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
                            "remark": textareaRemark.text,
                            "complainsRemark": textareaRemark.text
                          };

                          // * Approve api
                          EFormThreads()
                              .eformApproveThreads(params: params)
                              .then((value) async {
                            // * Load task forgot time attendance
                            await fetchSearchSelfTaskCubit(
                                firstLoad: true, taskType: 3);

                            Future.delayed(Duration(milliseconds: 500));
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
                //   setState(() {
                //     textareaRemarkFocus = true;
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
              width: 140,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: ElevatedButton(
                  onPressed: () {
                    if (textareaRemark.text.isNotEmpty) {
                      showDialog<String>(
                        context: context,
                        builder: (BuildContext context) => AlertDialog(
                          title: Text(context.t.notApprove),
                          content: Text(
                            context.t.doYouWantToSaveIt,
                            style: TextStyle(fontSize: 14.0),
                          ),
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
                                printLoggerDev("Not approve");

                                var params = {
                                  "requestId": widget.requestId,
                                  "remark": textareaRemark.text,
                                  "complainsRemark": textareaRemark.text
                                };

                                // * Not approve api
                                EFormThreads()
                                    .eformNotApproveThreads(params: params)
                                    .then((value) async {
                                  // * Load task forgot time attendance
                                  await fetchSearchSelfTaskCubit(
                                      firstLoad: true, taskType: 3);

                                  Future.delayed(
                                      const Duration(milliseconds: 500));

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
                    } else {
                      setState(() {
                        textareaRemarkFocus = true;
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
                if (textareaRemark.text.isNotEmpty) {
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
                            printLoggerDev("Reject");

                            var params = {
                              "requestId": widget.requestId,
                              "remark": textareaRemark.text,
                              "complainsRemark": textareaRemark.text
                            };

                            // * Not reject
                            EFormThreads()
                                .eformRejectThreads(params: params)
                                .then((value) async {
                              // * Load task forgot time attendance
                              await fetchSearchSelfTaskCubit(
                                  firstLoad: true, taskType: 3);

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
                } else {
                  setState(() {
                    textareaRemarkFocus = true;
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

  // * Approver Timeline
  Widget approverTimelineWidget() {
    return Expanded(
      child: Container(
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

                      printLoggerDev(
                          "itemApprover :${itemApprover} itemsModel : ${itemsModel.items} ");
                      return ListView.builder(
                          itemCount: itemApprover.length,
                          itemBuilder: (BuildContext context, int index) {
                            ItemApprover itemProfile = itemApprover[index];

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
                  style: TextStyle(fontSize: 14.0),
                )
              : Column(
                  children: [
                    Text(
                      context.t.travelExpenseRequestForm,
                      style: const TextStyle(fontSize: 14.0),
                    ),
                    Text(
                      widget.requestNo,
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
          child: widget.boxBtnApprove
              ? Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: SingleChildScrollView(
                        child: Column(
                          children: [
                            // * Profile and detail.
                            profileDetailWidget(),
                            // * Remark
                            widget.actionTypeStatus != 3
                                ? remarkWidget()
                                : SizedBox(),
                          ],
                        ),
                      ),
                    ),

                    // * Button action || Timeline
                    widget.actionTypeStatus != 3
                        ? buttonGropWidget()
                        : const SizedBox()
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // * Profile and detail.
                    profileDetailWidget(),

                    // * Approver Timeline
                    approverTimelineWidget()
                  ],
                ),
        ),
      ),
    );
  }
}
