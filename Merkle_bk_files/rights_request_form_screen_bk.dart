import 'package:Merkle/app/data/data_file.dart';
import 'package:Merkle/app/models/model_general_req.dart';
import 'package:Merkle/base/app/view/base_screen.dart';
import 'package:flutter/material.dart';

import '../../../../app/routes/app_routes.dart';
import '../../../../app/view/appbar/appbar_widget.dart';
import '../../../../base/color_data.dart';
import '../../../../base/constant.dart';
import '../../../../base/resizer/fetch_pixels.dart';
import '../../../../base/widget_utils.dart';
import '../../../base/app/widget/textfield/text_field_widget.dart';
import '../../../base/linear_gradient_data.dart';
import '../../../base/stepper.dart';
import '../../../gen/strings.g.dart';
import '../../../repo/repository.dart';
import '../../data/data_json.dart';
import '../../models/merkle/model_textform.dart';

class RightsRequestFormScreen extends StatefulWidget {
  const RightsRequestFormScreen({Key? key}) : super(key: key);

  @override
  State<RightsRequestFormScreen> createState() =>
      _RightsRequestFormScreenState();
}

class _RightsRequestFormScreenState extends State<RightsRequestFormScreen> {
  void backToPrev() {
    Constant.backToPrev(context);
  }

  TextEditingController nameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  TextEditingController telController = TextEditingController();
  TextEditingController emailController = TextEditingController();

  bool _validateEmail = false;
  bool _validateName = false;
  bool _validateLastname = false;
  bool _validatetel = false;

  String textEmailErrorFormatValid = "";
  String textNamelValid = "Please enter valid name ";
  String textLastnameValid = "Please enter valid Lastname";
  String texttelValid = "Please enter valid Password";
  String textEmailValid = "Please enter valid email address";
  String? urlReq = '';

  final nameFieldKey = GlobalKey<FormFieldState>();
  FocusNode nameFocusNode = FocusNode();
  Color nameBorderColorTextField = borderColor;
  bool validatesname = false;

  final lastnameFieldKey = GlobalKey<FormFieldState>();
  FocusNode lastnameFocusNode = FocusNode();
  Color lastnameBorderColorTextField = borderColor;
  bool validateslastname = false;

  final telFieldKey = GlobalKey<FormFieldState>();
  FocusNode telFocusNode = FocusNode();
  Color telBorderColorTextField = borderColor;
  bool validatestel = false;

  final emailFieldKey = GlobalKey<FormFieldState>();
  FocusNode emailFocusNode = FocusNode();
  Color emailBorderColorTextField = borderColor;
  bool validatesemail = false;

  // * เพศ
  List<ItemTextForm> listRelationship = [];
  String? selectedRelation = "0";

  var horspace = FetchPixels.getPixelHeight(20);
  int currentStep = 0;
  bool hide = false;

  //* scrollController
  bool isShowAccept = false;
  ScrollController? _scrollController;

  List<ModelGeneral> generalInfoReq = DataFile.generalReq;

  List mockupData = [
    'ได้รับคำร้องขอของเจ้าของข้อมูล',
    'ตรวจสอบตัวตนของผู้ยื่นคำร้องขอ',
    'พิจารณาความถูกต้องของคำขอ',
    'พิจารณาดำเนินการตามสิทธิที่ร้องขอ',
    'แจ้งผลการพิจารณาดำเนินการตามสิทธิที่ร้องขอ',
    'รวบรวมข้อมูลที่ได้รับการร้องขอให้ชี้แจง',
    'ดำเนินการตามสิทธิที่ร้องขอ',
  ];

  String textSecondPage2 =
      '      บริษัทฯ ขอแจ้งให้ทราบว่า หากเกิดกรณีดังต่อไปนี้ บริษัทฯ อาจจำเป็นต้องปฏิเสธคำร้องขอของท่านเพื่อให้เป็นไปตามกฎหมายที่เกี่ยวข้อง ท่านไม่สามารถแสดงให้เห็นอย่างชัดเจนได้ว่าผู้ยื่นคำร้องเป็นเจ้าของข้อมูลหรือมีอำนาจในการยื่นคำร้องขอดังกล่าว คำร้องขอดังกล่าวไม่สมเหตุผล อาทิ กรณีที่ผู้ร้องขอไม่มีสิทธิในการขอเข้าถึงข้อมูลส่วนบุคคล หรือ ไม่มีข้อมูลส่วนบุคคลนั้น อยู่ที่บริษัทฯ เป็นต้น คำร้องขอดังกล่าวเป็นคำร้องขอฟุ่มเฟือย อาทิ เป็นคำร้องขอลักษณะที่มีลักษณะเดียวกัน หรือมีเนื้อหาเดียวกันซ้ำๆกันโดยไม่มีเหตุผลอันสมควร บริษัทฯ ไม่สามารถให้ท่านเข้าถึงข้อมูล ทำสำเนา หรือเปิดเผยการได้มาซึ่งข้อมูลส่วนบุคคลได้ เนื่องจากเป็นการปฏิบัติตามกฎหมาย หรือคำสั่งศาล และการปฏิบัติตามคำขอนั้นจะส่งผลกระทบที่อาจก่อให้เกิดความเสียหายต่อสิทธิและเสรีภาพของบุคคลอื่น อาทิ การเปิดเผยข้อมูลนั้นเป็นการเปิดเผยข้อมูลส่วนบุคคล ของบุคคลที่สามด้วย หรือ เป็นการเปิดเผยทรัพย์สินทางปัญญา หรือ ความลับทางการค้าของบุคคลที่สามนั้น';
  String textSecondPage1 =
      '      ท่านต้องมีหลักฐานยืนยันเพื่อแสดงว่าการร้องขอนี้ เป็นจริง โดยการยืนยันคำร้องผ่านอีเมล \n  \n      ข้าพเจ้าได้อ่านและเข้าใจข้อความในแบบคำขอนี้ดีแล้ว และยืนยันว่าข้อมูลที่ข้าพเจ้าระบุในแบบคำขอนี้ ถูกต้อง และเป็นจริงทุกประการ ข้าพเจ้ารับรองว่าการใช้สิทธิ ดังกล่าวเป็นการใช้สิทธิที่ข้าพจึงพึงมีโดยชอบด้วย กฎหมาย \n ';

  // final WebViewController controller = WebViewController()
  //   ..setJavaScriptMode(JavaScriptMode.unrestricted)
  //   ..setBackgroundColor(const Color(0x00000000))
  //   ..loadRequest(Uri.parse('https://recaptcha-app.vercel.app'));
  @override
  void initState() {
    //* scrollController
    _scrollController = ScrollController();

    super.initState();
    // * เพศ
    TextFormModel relationItems = TextFormModel.fromJson(DataJson.relationship);
    listRelationship = relationItems.items ?? [];

    Future.delayed(Duration.zero, () {
      dynamic arg = (ModalRoute.of(context)?.settings.arguments ??
          <String, dynamic>{}) as Map;
      urlReq = arg.containsKey("urlReq") ? arg["urlReq"] : "";
    });
  }

  int currentStep_2 = 2;
  int stepLength = 2;
  late bool complete;

  next() {
    if (currentStep_2 <= stepLength) {
      goTo(currentStep_2 + 1);
    }
  }

  back() {
    if (currentStep_2 > 1) {
      goTo(currentStep_2 - 1);
    }
  }

  goTo(int step) {
    setState(() => currentStep_2 = step);
    if (currentStep_2 > stepLength) {
      setState(() => complete = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    FetchPixels(context);
    return BaseScreen(
      appBar: appbarWidget(
        title: getCustomFont(context.t.rightsRequestForm, 22, Colors.white, 1,
            fontWeight: FontWeight.w700, textAlign: TextAlign.center),
        leading: IconButton(
          onPressed: () {
            backToPrev();
          },
          icon: const Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: Colors.white,
        ),
        child: SafeArea(
          child: getPaddingWidget(
            EdgeInsets.symmetric(horizontal: horspace),
            Stack(
              children: [
                Column(
                  children: [
                    getVerSpace(FetchPixels.getPixelHeight(45.0)),
                    Expanded(
                      child: Column(
                        children: [
                          getCustomLinearGradientFont(
                              context.t.formforrequesting, 16, 2,
                              fontWeight: FontWeight.w600),
                          NumberStepper(
                            totalSteps: stepLength,
                            width: MediaQuery.of(context).size.width,
                            curStep: currentStep_2,
                            stepCompleteColor: merkleTealColor,
                            currentStepColor: Colors.white,
                            inactiveColor: Color(0xffbababa),
                            lineWidth: FetchPixels.getPixelHeight(3.2),
                            labels: ['ข้อมูล', 'เอกสารยืนยันตัวตน'],
                          ),
                          getVerSpace(FetchPixels.getPixelHeight(20.0)),
                          Expanded(
                            child: Container(
                              child: currentStep_2 <= stepLength
                                  ? firstStep2()
                                  : secondStep2(),
                            ),
                          )
                        ],
                      ),
                    ),
                    currentStep_2 <= stepLength
                        ? nextButtom()
                        : secondPageButtom(),
                    getVerSpace(FetchPixels.getPixelHeight(40.0)),
                  ],
                ),
                Positioned.fill(
                  bottom: FetchPixels.getPixelHeight(150.0),
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: (!isShowAccept)
                        ? GestureDetector(
                            onTap: () {
                              _scrollController
                                  ?.animateTo(1400,
                                      duration:
                                          const Duration(milliseconds: 1000),
                                      curve: Curves.easeInOut)
                                  .then((value) {
                                debugPrint("End content");
                              });

                              setState(() {
                                isShowAccept = true;
                              });
                            },
                            child: Container(
                              transform:
                                  Matrix4.translationValues(0.0, 30, 0.0), //
                              child: getAssetImage(
                                "merkle/circle-down.png",
                                width: FetchPixels.getPixelHeight(80),
                                height: FetchPixels.getPixelHeight(80),
                              ),
                            ),
                          )
                        : const SizedBox(),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget backupStepper() {
    return Expanded(
      child: Theme(
        data: Theme.of(context).copyWith(
          canvasColor: Colors.white,
        ),
        child: Stepper(
          // physics: ClampingScrollPhysics(),
          controller: _scrollController,
          elevation: 0,
          controlsBuilder: (BuildContext ctx, ControlsDetails dtl) {
            return currentStep > 0 ? const SizedBox() : const SizedBox();
          },
          currentStep: currentStep,
          connectorColor: MaterialStateProperty.all(merkleTealColor),
          type: StepperType.horizontal,
          onStepTapped: (step) => tapped(step),
          onStepContinue: continued,
          onStepCancel: cancel,
          steps: <Step>[
            firstStep(),
            secondStep(),
          ],
        ),
      ),
    );
  }

  Step firstStep() {
    return Step(
      title: const Text(''),
      label: SizedBox(
        width: FetchPixels.getPixelWidth(120),
        child: getCustomFont('ข้อมูล', 13, Colors.black, 2,
            fontWeight: FontWeight.w400, textAlign: TextAlign.center),
      ),
      content: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                        horizontal: FetchPixels.getPixelWidth(10)),
                    child: getCustomLinearGradientFont(
                        'ขั้นตอนสำหรับการปฏิบัติหน้าที่ \n ของผู้ควบคุมข้อมูลเมื่อเจ้าของข้อมูลร้องขอ',
                        14,
                        2,
                        textAlign: TextAlign.center,
                        fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            getVerSpace(FetchPixels.getPixelHeight(20.0)),
            listMockup(),
            // getVerSpace(FetchPixels.getPixelHeight(20.0)),
            getRichText(
                context.t.theofficerswill,
                merkleGrey40Color,
                FontWeight.w400,
                13,
                context.t.takeactionwithin30days,
                merkleGrey40Color,
                FontWeight.w400,
                13,
                context.t.fromreceiving,
                textAlign: TextAlign.start),
            // spanText('โดยเจ้าหน้าที่จะ', 'ดำเนินการภายใน 30 วัน \n',
            //     'นับแต่ได้รับคำขอตามพระราชบัญญัติคุ้มครองข้อมูลส่วนบุคคล พ.ศ. 2562 มาตรา 30 วรรค 4'),
            getVerSpace(FetchPixels.getPixelHeight(20.0)),
            Row(
              children: [
                getCustomFont('ข้อมูลทั่วไป', 18, Colors.black, 2,
                    fontWeight: FontWeight.w700),
              ],
            ),
            getVerSpace(FetchPixels.getPixelHeight(10.0)),
            Row(
              children: [
                getCustomFont('ประเภทความสัมพันธ์', 15, Colors.black, 2,
                    fontWeight: FontWeight.w700),
                getHorSpace(FetchPixels.getPixelWidth(5)),
                getCustomFont('*', 15, Colors.red, 2,
                    fontWeight: FontWeight.w700),
              ],
            ),
            getVerSpace(FetchPixels.getPixelHeight(10)),
            radioButtonWidget(
                title: '',
                selectedDefault: selectedRelation,
                items: listRelationship,
                onTap: (_) {
                  setState(() {
                    selectedRelation = _;
                  });
                }),
            getVerSpace(FetchPixels.getPixelHeight(10)),
            itemTitle('ชื่อเต็ม', 15, Colors.black, FontWeight.w700),
            getVerSpace(FetchPixels.getPixelHeight(10)),
            getDefaultTextFiledWithLabel(context, 'ชื่อ', nameController,
                height: FetchPixels.getPixelHeight(55), isEnable: false),

            if (_validateName) ...[
              getVerSpace(FetchPixels.getPixelHeight(5)),
              getCustomFont(textNamelValid, 15, Colors.red, 1,
                  fontWeight: FontWeight.w400, textAlign: TextAlign.start),
            ],
            getVerSpace(FetchPixels.getPixelHeight(10)),
            getDefaultTextFiledWithLabel(context, 'นามสกุล', lastnameController,
                height: FetchPixels.getPixelHeight(55), isEnable: false),
            if (_validateLastname) ...[
              getVerSpace(FetchPixels.getPixelHeight(5)),
              getCustomFont(textLastnameValid, 15, Colors.red, 1,
                  fontWeight: FontWeight.w400, textAlign: TextAlign.start),
            ],
            getVerSpace(FetchPixels.getPixelHeight(20)),
            itemTitle('เบอร์โทรติดต่อ', 15, Colors.black, FontWeight.w700),
            getDefaultTextFiledWithLabel(
                context, 'เบอร์โทรศัพท์', telController,
                height: FetchPixels.getPixelHeight(55), isEnable: false),
            if (_validatetel) ...[
              getVerSpace(FetchPixels.getPixelHeight(5)),
              getCustomFont(texttelValid, 15, Colors.red, 1,
                  fontWeight: FontWeight.w400, textAlign: TextAlign.start),
            ],
            getVerSpace(FetchPixels.getPixelHeight(20)),
            itemTitle('อีเมล', 15, Colors.black, FontWeight.w700),
            getDefaultTextFiledWithLabel(context, 'อีเมล', emailController,
                height: FetchPixels.getPixelHeight(55), isEnable: false),
            if (_validateEmail) ...[
              getVerSpace(FetchPixels.getPixelHeight(5)),
              getCustomFont(textEmailValid, 15, Colors.red, 1,
                  fontWeight: FontWeight.w400, textAlign: TextAlign.start),
            ],
            getVerSpace(FetchPixels.getPixelHeight(30)),
          ],
        ),
      ),
      isActive: currentStep >= 0,
      state: currentStep >= 0 ? StepState.complete : StepState.disabled,
    );
  }

  Step secondStep() {
    return Step(
      title: const Text(''),
      label: SizedBox(
        width: FetchPixels.getPixelWidth(120),
        child: getCustomFont(
          'เอกสาร ยืนยันตัวตน',
          13,
          Colors.black,
          2,
          fontWeight: FontWeight.w400,
          textAlign: TextAlign.center,
        ),
      ),
      content: Column(
        children: <Widget>[
          documentSlide('เอกสารประกอบคำร้องขอ', textSecondPage1,
              'ข้อสงวนสิทธิของผู้ควบคุมข้อมูล', textSecondPage2),
          getVerSpace(FetchPixels.getPixelHeight(20.0)),
          itemTitle('CAPTCHA', 14, Colors.black, FontWeight.w600),
          getCustomFont('RE-Captcha', 15, Colors.black, 2),
          // Container(
          //   height: 100, // Provide a bounded height
          //   alignment: Alignment.center,
          //   child: WebViewWidget(
          //     controller: controller,
          //   ),
          // ),
          // getPaddingWidget(
          //   EdgeInsets.symmetric(horizontal: horspace),
          //  ,
          // ),
          getVerSpace(FetchPixels.getPixelHeight(20.0)),
        ],
      ),
      isActive: currentStep >= 0,
      state: currentStep >= 1 ? StepState.complete : StepState.disabled,
    );
  }

  Widget firstStep2() {
    return SingleChildScrollView(
      controller: _scrollController,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: [
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: FetchPixels.getPixelWidth(10)),
                  child: getCustomLinearGradientFont(
                      context.t.proceduresforperforming, 14, 2,
                      textAlign: TextAlign.center, fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          getVerSpace(FetchPixels.getPixelHeight(20.0)),
          // getSvgImage('merkle/permission.svg'),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              getAssetImage('merkle/permission_png.png',
                  width: 370, height: 310),
            ],
          ),
          // listMockup(),
          // getVerSpace(FetchPixels.getPixelHeight(20.0)),
          getRichText(
              context.t.theofficerswill,
              merkleGrey40Color,
              FontWeight.w400,
              13,
              context.t.takeactionwithin30days,
              merkleGrey40Color,
              FontWeight.w400,
              13,
              context.t.fromreceiving,
              textAlign: TextAlign.start),
          // spanText('โดยเจ้าหน้าที่จะ', 'ดำเนินการภายใน 30 วัน \n',
          //     'นับแต่ได้รับคำขอตามพระราชบัญญัติคุ้มครองข้อมูลส่วนบุคคล พ.ศ. 2562 มาตรา 30 วรรค 4'),
          getVerSpace(FetchPixels.getPixelHeight(20.0)),
          Row(
            children: [
              getCustomFont(context.t.generalInformation, 18, Colors.black, 2,
                  fontWeight: FontWeight.w700),
            ],
          ),
          getVerSpace(FetchPixels.getPixelHeight(10.0)),
          Row(
            children: [
              getCustomFont(context.t.relationshiptype, 15, Colors.black, 2,
                  fontWeight: FontWeight.w700),
              getHorSpace(FetchPixels.getPixelWidth(5)),
              getCustomFont('*', 15, Colors.red, 2,
                  fontWeight: FontWeight.w700),
            ],
          ),
          getVerSpace(FetchPixels.getPixelHeight(10)),
          radioButtonWidget(
              title: '',
              selectedDefault: selectedRelation,
              items: listRelationship,
              onTap: (_) {
                setState(() {
                  selectedRelation = _;
                });
              }),
          getVerSpace(FetchPixels.getPixelHeight(10)),
          itemTitle(context.t.fullname, 15, Colors.black, FontWeight.w700),
          getVerSpace(FetchPixels.getPixelHeight(10)),
          TextFieldWidget(
            keyText: nameFieldKey,
            hintText: context.t.name,
            borderColor: nameBorderColorTextField,
            controller: nameController,
            focusNode: nameFocusNode,
            inputFormatters: [],
            onFocusChange: (hasFocus) {
              // log("hasFocus : ${hasFocus}");
              if (hasFocus) {
                setState(() {
                  nameBorderColorTextField = blueColor;
                  nameFocusNode.canRequestFocus = true;
                });
              } else {
                setState(() {
                  nameBorderColorTextField = borderColor;
                  nameFocusNode.canRequestFocus = false;
                });
              }
            },
            onChangedFunction: (value) async {
              // log("onChangedFunction value : ${value}");

              if (value == "") {
                _validateName = true;
              } else {
                _validateName = false;
              }
              setState(() {});
              setState(() {});
            },
          ),
          if (_validateName) ...[
            getVerSpace(FetchPixels.getPixelHeight(5)),
            getCustomFont(textNamelValid, 15, Colors.red, 1,
                fontWeight: FontWeight.w400, textAlign: TextAlign.start),
          ],
          getVerSpace(FetchPixels.getPixelHeight(10)),

          TextFieldWidget(
            keyText: lastnameFieldKey,
            hintText: context.t.lastname,
            borderColor: lastnameBorderColorTextField,
            controller: lastnameController,
            focusNode: lastnameFocusNode,
            inputFormatters: [],
            onFocusChange: (hasFocus) {
              // log("hasFocus : ${hasFocus}");
              if (hasFocus) {
                setState(() {
                  lastnameBorderColorTextField = blueColor;
                  lastnameFocusNode.canRequestFocus = true;
                });
              } else {
                setState(() {
                  lastnameBorderColorTextField = borderColor;
                  lastnameFocusNode.canRequestFocus = false;
                });
              }
            },
            onChangedFunction: (value) async {
              // log("onChangedFunction value : ${value}");

              if (value == "") {
                _validateLastname = true;
              } else {
                _validateLastname = false;
              }
              setState(() {});
              setState(() {});
            },
          ),
          if (_validateLastname) ...[
            getVerSpace(FetchPixels.getPixelHeight(5)),
            getCustomFont(textLastnameValid, 15, Colors.red, 1,
                fontWeight: FontWeight.w400, textAlign: TextAlign.start),
          ],
          getVerSpace(FetchPixels.getPixelHeight(20)),
          itemTitle(context.t.contactnumber, 15, Colors.black, FontWeight.w700),

          TextFieldWidget(
            keyText: telFieldKey,
            hintText: context.t.telephonenumber,
            borderColor: telBorderColorTextField,
            controller: telController,
            focusNode: telFocusNode,
            inputFormatters: [],
            onFocusChange: (hasFocus) {
              // log("hasFocus : ${hasFocus}");
              if (hasFocus) {
                setState(() {
                  telBorderColorTextField = blueColor;
                  telFocusNode.canRequestFocus = true;
                });
              } else {
                setState(() {
                  telBorderColorTextField = borderColor;
                  telFocusNode.canRequestFocus = false;
                });
              }
            },
            onChangedFunction: (value) async {
              // log("onChangedFunction value : ${value}");

              if (value == "") {
                _validatetel = true;
              } else {
                _validatetel = false;
              }
              setState(() {});
              setState(() {});
            },
          ),
          if (_validatetel) ...[
            getVerSpace(FetchPixels.getPixelHeight(5)),
            getCustomFont(texttelValid, 15, Colors.red, 1,
                fontWeight: FontWeight.w400, textAlign: TextAlign.start),
          ],
          getVerSpace(FetchPixels.getPixelHeight(20)),
          itemTitle(context.t.email, 15, Colors.black, FontWeight.w700),

          TextFieldWidget(
            keyText: emailFieldKey,
            hintText: context.t.email,
            borderColor: emailBorderColorTextField,
            controller: emailController,
            focusNode: emailFocusNode,
            inputFormatters: [],
            onFocusChange: (hasFocus) {
              // log("hasFocus : ${hasFocus}");
              if (hasFocus) {
                setState(() {
                  emailBorderColorTextField = blueColor;
                  emailFocusNode.canRequestFocus = true;
                });
              } else {
                setState(() {
                  emailBorderColorTextField = borderColor;
                  emailFocusNode.canRequestFocus = false;
                });
              }
            },
            onChangedFunction: (value) async {
              // log("onChangedFunction value : ${value}");

              if (value == "") {
                _validateEmail = true;
              } else {
                _validateEmail = false;
              }
              setState(() {});
              setState(() {});
            },
          ),
          if (_validateEmail) ...[
            getVerSpace(FetchPixels.getPixelHeight(5)),
            getCustomFont(textEmailValid, 15, Colors.red, 1,
                fontWeight: FontWeight.w400, textAlign: TextAlign.start),
          ],
          getVerSpace(FetchPixels.getPixelHeight(30)),
        ],
      ),
    );
  }

  Widget secondStep2() {
    return Column(
      children: <Widget>[
        documentSlide('เอกสารประกอบคำร้องขอ', textSecondPage1,
            'ข้อสงวนสิทธิของผู้ควบคุมข้อมูล', textSecondPage2),
        getVerSpace(FetchPixels.getPixelHeight(20.0)),
        itemTitle('CAPTCHA', 14, Colors.black, FontWeight.w600),
        getCustomFont('RE-Captcha', 15, Colors.black, 2),
        // Container(
        //   height: 100, // Provide a bounded height
        //   alignment: Alignment.center,
        //   child: WebViewWidget(
        //     controller: controller,
        //   ),
        // ),
        // getPaddingWidget(
        //   EdgeInsets.symmetric(horizontal: horspace),
        //  ,
        // ),
        getVerSpace(FetchPixels.getPixelHeight(20.0)),
      ],
    );
  }

  Widget documentSlide(String firstTitle, String firstContent,
      String secondTitle, String secondContent) {
    Widget child = SingleChildScrollView(
      child: getPaddingWidget(
          EdgeInsets.symmetric(horizontal: horspace),
          Column(
            children: [
              Row(
                children: [
                  getMultilineCustomFont(firstTitle, 15, merkleBlueColor,
                      fontWeight: FontWeight.w700,
                      textAlign: TextAlign.start,
                      txtHeight: 1.5),
                ],
              ),
              getMultilineCustomFont(firstContent, 15, Colors.black,
                  txtHeight: 1.5),
              Row(
                children: [
                  getMultilineCustomFont(secondTitle, 15, merkleBlueColor,
                      fontWeight: FontWeight.w700,
                      textAlign: TextAlign.start,
                      txtHeight: 1.5),
                ],
              ),
              getMultilineCustomFont(secondContent, 15, Colors.black,
                  txtHeight: 1.5),
            ],
          )),
    );

    return getPaddingWidget(
        EdgeInsets.symmetric(
          horizontal: 0,
        ),
        Container(
          padding:
              EdgeInsets.symmetric(vertical: FetchPixels.getPixelHeight(10.0)),
          width: FetchPixels.getPixelWidth(374),
          height: FetchPixels.getPixelHeight(392),
          decoration: BoxDecoration(
              color: Colors.white,
              // border: Border.all(color: Colors.black),
              borderRadius: BorderRadius.all(Radius.circular(10.0)),
              boxShadow: [
                BoxShadow(
                    color: shadowColor,
                    blurRadius: 20,
                    offset: const Offset(0, 7))
              ]),
          child: child,
        ));
  }

  Widget radioButtonWidget({
    title = "",
    double height = 200.00,
    required selectedDefault,
    required List<ItemTextForm> items,
    required Function onTap,
  }) {
    // setState(() {});
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        if (title != "") ...[
          SizedBox(
            width: FetchPixels.getPixelHeight(double.infinity),
            child: itemTitle(title, 15, Colors.black, FontWeight.w400),
          ),
        ],
        SizedBox(
          height: FetchPixels.getPixelHeight(height),
          child: ListView.builder(
            // scrollDirection: Axis.vertical,
            physics: const NeverScrollableScrollPhysics(),
            // shrinkWrap: false,
            // shrinkWrap: true,
            itemCount: items.length,
            itemBuilder: (BuildContext context, int index) {
              ItemTextForm item = items[index];
              var name = item.name;
              var value = item.value;
              return GestureDetector(
                onTap: () => onTap(value),
                child: Container(
                  alignment: Alignment.centerLeft,
                  height: FetchPixels.getPixelHeight(30),
                  margin:
                      EdgeInsets.only(right: FetchPixels.getPixelHeight(10)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      getSvgImage(
                        selectedDefault == value
                            ? 'merkle/active_radio.svg'
                            : "inactive_radio.svg",
                        // 'merkle/active_radio.svg',
                        height: FetchPixels.getPixelHeight(24),
                        width: FetchPixels.getPixelHeight(24),
                      ),
                      getHorSpace(FetchPixels.getPixelHeight(10.0)),
                      getCustomFont("$name", 16, Colors.black, 2),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget itemTitle(String title, double fontSize, Color fontColor,
      FontWeight fontWeightTitle) {
    return Row(
      children: [
        getCustomFont(
          "$title ",
          fontSize,
          fontColor,
          2,
          fontWeight: fontWeightTitle,
          textAlign: TextAlign.start,
        ),
        // getRichText(title, fontColor, FontWeight.w400, fontSize, "", fontColor,
        //     FontWeight.w400, fontSize, "",
        //     textAlign: TextAlign.start),
        Expanded(
          child: getCustomFont(
            "*",
            fontSize,
            merkleErrorColor,
            2,
            fontWeight: fontWeightTitle,
            textAlign: TextAlign.start,
          ),
        ),
      ],
    );
  }

  Widget listMockup() {
    return ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: mockupData.length,
        itemBuilder: (context, index) {
          dynamic datainList = mockupData[index];
          return Column(
            children: [
              Container(
                padding: EdgeInsets.all(FetchPixels.getPixelWidth(8.0)),
                decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 1.5),
                    borderRadius: BorderRadius.all(Radius.circular(8.0))),
                child: Row(
                  children: [
                    Expanded(
                        child: Center(
                      child: getCustomFont(datainList, 16, Colors.black, 2),
                    )),
                  ],
                ),
              ),
              getAssetImage('merkle/arrow-down.png')
            ],
          );
        });
  }

  Widget nextButtom() {
    return Row(
      children: <Widget>[
        Expanded(
          child: getPaddingWidget(
            EdgeInsets.symmetric(horizontal: horspace),
            getLinearGradientButton(
              context,
              'ต่อไป',
              Colors.white,
              () {
                setState(() {
                  _validateName = nameController.text.isEmpty;
                  _validateLastname = lastnameController.text.isEmpty;
                  _validatetel = telController.text.isEmpty;
                  _validateEmail = emailController.text.isEmpty;
                });
                if (nameController.text.isEmpty) {
                  setState(() {});
                  return false;
                } else if (lastnameController.text.isEmpty) {
                  setState(() {});
                  return false;
                } else if (telController.text.isEmpty) {
                  setState(() {});
                  return false;
                } else if (emailController.text.isEmpty) {
                  setState(() {});
                  return false;
                } else {
                  next();
                }
              },
              16,
              weight: FontWeight.w600,
              borderRadius:
                  BorderRadius.circular(FetchPixels.getPixelHeight(15)),
              buttonHeight: FetchPixels.getPixelHeight(60),
              isLinearGradient: true,
              linearGradient: linearGradientBnt,
            ),
          ),
        ),
      ],
    );
  }

  Widget secondPageButtom() {
    return Row(
      children: <Widget>[
        Expanded(
          child: checkingBotton('ตรวจสอบข้อมูล'),
        ),
        getHorSpace(FetchPixels.getPixelHeight(10)),
        Expanded(
          child: submitButton(),
        ),

        //
      ],
    );
  }

  Widget submitButton() {
    return getLinearGradientButton(
      context,
      'ยืนยัน',
      Colors.white,
      () {
        showModalBottomSheet(
            barrierColor: barrierColorModal,
            useRootNavigator: true,
            isScrollControlled: true,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                    top: Radius.circular(FetchPixels.getPixelHeight(16)))),
            constraints: BoxConstraints(
              maxWidth: FetchPixels.getPixelWidth(double.infinity),
            ),
            context: context,
            builder: (context) {
              return Wrap(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft:
                              Radius.circular(FetchPixels.getPixelHeight(16)),
                          topRight:
                              Radius.circular(FetchPixels.getPixelHeight(16))),
                      color: Repository.primaryScreenColor(context),
                    ),
                    padding: EdgeInsets.symmetric(
                        horizontal: FetchPixels.getPixelHeight(20)),
                    child: Column(
                      children: [
                        getVerSpace(FetchPixels.getPixelHeight(20.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            getCustomLinearGradientFont(
                              context.t.submitRequestForm,
                              18,
                              2,
                              fontWeight: FontWeight.w700,
                            ),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(25.0)),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            getCustomFont(
                                context.t.confirmComplaint, 15, Colors.black, 2,
                                fontWeight: FontWeight.w400),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(40.0)),
                        Row(
                          children: <Widget>[
                            Expanded(
                              child: cancelBottoninModal(),
                            ),
                            getHorSpace(FetchPixels.getPixelHeight(30.0)),
                            Expanded(
                              child: submitBottoninModal(),
                            ),

                            //
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(30.0)),
                      ],
                    ),
                  ),
                ],
              );
            });
      },
      16,
      weight: FontWeight.w600,
      borderRadius: BorderRadius.circular(FetchPixels.getPixelHeight(10)),
      buttonHeight: FetchPixels.getPixelHeight(50),
      isLinearGradient: true,
      linearGradient: linearGradientBnt,
    );
  }

  Widget checkingBotton(String label) {
    return GestureDetector(
      onTap: () {
        showModalBottomSheet(
            barrierColor: barrierColorModal,
            useRootNavigator: true,
            isScrollControlled: true,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                    top: Radius.circular(FetchPixels.getPixelHeight(16)))),
            constraints: BoxConstraints(
              maxWidth: FetchPixels.getPixelWidth(double.infinity),
            ),
            context: context,
            builder: (context) {
              return Wrap(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft:
                              Radius.circular(FetchPixels.getPixelHeight(16)),
                          topRight:
                              Radius.circular(FetchPixels.getPixelHeight(16))),
                      color: Repository.primaryScreenColor(context),
                    ),
                    padding: EdgeInsets.symmetric(
                        horizontal: FetchPixels.getPixelHeight(20)),
                    child: Column(
                      children: [
                        getVerSpace(FetchPixels.getPixelHeight(20.0)),
                        Row(
                          children: [
                            getCustomLinearGradientFont(
                              'ข้อมูลทั่วไป',
                              18,
                              2,
                              fontWeight: FontWeight.w700,
                            ),
                          ],
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(10.0)),
                        Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: shadowColor,
                                    spreadRadius: 5,
                                    blurRadius: 7,
                                    offset: Offset(
                                        0, 2), // changes position of shadow
                                  ),
                                  //you can set more BoxShadow() here
                                ],
                                borderRadius: BorderRadius.circular(10.0)),
                            height: FetchPixels.getPixelHeight(350),
                            child: Expanded(
                              child: generalInfo(),
                            )),
                        getVerSpace(FetchPixels.getPixelHeight(20.0)),
                        GestureDetector(
                          onTap: () {
                            Navigator.pop(context);
                          },
                          child: getPaddingWidget(
                              EdgeInsets.symmetric(horizontal: horspace),
                              Container(
                                height: 43.0,
                                decoration: kGradientBoxDecoration,
                                child: Padding(
                                  padding: const EdgeInsets.all(0.2),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    width: double.infinity,
                                    height: double.infinity,
                                    child: Center(
                                        child: getCustomLinearGradientFont(
                                            'Close', 16, 2,
                                            fontWeight: FontWeight.w600)),
                                  ),
                                ),
                              )),
                        ),
                        getVerSpace(FetchPixels.getPixelHeight(20.0)),
                      ],
                    ),
                  ),
                ],
              );
            });
      },
      child: Container(
        height: FetchPixels.getPixelHeight(50),
        decoration: kGradientBoxDecoration,
        child: Padding(
          padding: const EdgeInsets.all(0.2),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            width: double.infinity,
            height: double.infinity,
            child: Center(
              child: getCustomLinearGradientFont(label, 16, 2),
            ),
          ),
        ),
      ),
    );
  }

  Widget submitBottoninModal() {
    return getLinearGradientButton(
      context,
      'ยืนยัน',
      Colors.white,
      () {
        Constant.sendToNext(context, Routes.submitReqRoute);
      },
      16,
      weight: FontWeight.w600,
      borderRadius: BorderRadius.circular(FetchPixels.getPixelHeight(10)),
      buttonHeight: FetchPixels.getPixelHeight(50),
      isLinearGradient: true,
      linearGradient: linearGradientBnt,
    );
  }

  Widget cancelBottoninModal() {
    return GestureDetector(
      onTap: () {
        Navigator.pop(context);
      },
      child: Container(
        height: FetchPixels.getPixelHeight(50),
        decoration: kGradientBoxDecoration,
        child: Padding(
          padding: const EdgeInsets.all(0.2),
          child: Container(
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(10)),
            width: double.infinity,
            height: double.infinity,
            child: Center(
                child: getCustomLinearGradientFont(context.t.cancel, 16, 2)),
          ),
        ),
      ),
    );
  }

  Widget generalInfo() {
    return ListView.builder(
        itemCount: generalInfoReq.length,
        itemBuilder: (context, index) {
          ModelGeneral dataInfo = generalInfoReq[index];
          return Column(
            children: [
              getVerSpace(FetchPixels.getPixelHeight(20.0)),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: FetchPixels.getPixelHeight(150.0),
                    child: getPaddingWidget(
                        EdgeInsets.symmetric(horizontal: 10),
                        getMultilineCustomFont(
                            '${dataInfo.title}', 14, merkleBlueColor,
                            fontWeight: FontWeight.w600, txtHeight: 1.3)),
                  ),
                  // getHorSpace(FetchPixels.getPixelWidth(30.0)),
                  Expanded(
                    child: getPaddingWidget(
                      EdgeInsets.symmetric(horizontal: horspace),
                      getMultilineCustomFont('${dataInfo.subTitle}', 16, grey40,
                          txtHeight: 1.3),
                    ),
                  )
                ],
              )
            ],
          );
        });
  }

  //------------LinearGradient Border--------------------
  final kGradientBoxDecoration = BoxDecoration(
    gradient: linearGradientBg,
    border: Border.all(
      color: Colors.transparent,
    ),
    borderRadius: BorderRadius.circular(10),
  );
  //------------LinearGradient Border--------------------

  Widget spanText(
    String firstLabel,
    String secondLabel,
    String thirdLabel,
  ) {
    return Row(
      children: [
        Expanded(
          child: RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: firstLabel,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                TextSpan(
                  text: secondLabel,
                  style: TextStyle(
                    color: merkleTealColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                TextSpan(
                  text: thirdLabel,
                  style: TextStyle(
                    color: Colors.grey[400],
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }

  tapped(int step) {
    setState(() => currentStep = step);
  }

  continued() {
    currentStep < 3 ? setState(() => currentStep += 1) : null;
  }

  cancel() {
    currentStep > 0 ? setState(() => currentStep -= 1) : null;
  }
}

enum StepEnabling { sequential, individual }
