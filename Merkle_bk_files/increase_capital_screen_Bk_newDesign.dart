import 'dart:async';
import 'dart:developer';
import 'dart:io';

import 'package:Merkle/app/data/data_json_2.dart';
import 'package:Merkle/app/models/merkle/model_paymethod.dart';
import 'package:Merkle/app/view/dialog/bottom_sheet/confirm_buy_qr_bottom_sheet.dart';
import 'package:Merkle/base/app/widget/loading/loading_widget.dart';
import 'package:Merkle/base/resizer/fetch_pixels.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gal/gal.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:image_picker/image_picker.dart';
import 'package:textfield_pattern_formatter/formatters/thousand_separator_decimal_formatter.dart';
import 'package:toastification/toastification.dart';

import '../../../../base/app/widget/arrow_back_widget.dart';
import '../../../../base/color_data.dart';
import '../../../../base/constant.dart';
import '../../../../base/linear_gradient_data.dart';
import '../../../../base/widget_utils.dart';
import '../../../../gen/strings.g.dart';
import '../../../../repo/repository.dart';
import '../../../base/app/widget/textfield/text_field_widget.dart';
import '../../../base/helper/formatter_date_helper.dart';
import '../../../base/helper/fund_deposit_verify_helper.dart';
import '../../../base/helper/fund_helper.dart';
import '../../../base/helper/tools_helper.dart';
import '../../../base/helper/upload_file_helper.dart';
import '../../../base/service_locator.dart';
import '../../../base/tablet/tablet_size_config.dart';
import '../../../services/api/shared/api_shared_threads.dart';
import '../../../services/cubit/fetch_fund_cubit.dart';
import '../../../services/cubit/tools/fetch_api_shared_cubit.dart';
import '../../cubit/fund/cubit_fund_detail/fund_detail_cubit.dart';
import '../../cubit/shared/cubit_bank_transfer/bank_transfer_cubit.dart';
import '../../cubit/shared/cubit_invest_amount/invest_amount_cubit.dart';
import '../../models/merkle/fund/model_fund_detail.dart';
import '../../models/merkle/model_button_qr.dart';
import '../../models/merkle/model_file.dart';
import '../../models/merkle/order/model_save_deposit_fund.dart';
import '../../models/merkle/shared/model_bank_transfer.dart';
import '../../models/merkle/shared/model_currencys.dart';
import '../../models/merkle/shared/model_invest_amount.dart';
import '../../view_models/view_models.dart';
import '../dialog/bottom_sheet/pad_number_bottom_sheet.dart';
import '../dialog/bottom_sheet/remove_bottom_sheet.dart';
import 'modal_bottom_sheet/increase_modal.dart';

class IncreaseCapitalScreen extends StatefulWidget {
  const IncreaseCapitalScreen({super.key});

  @override
  State<IncreaseCapitalScreen> createState() => _BuyQrScreenState();
}

class _BuyQrScreenState extends State<IncreaseCapitalScreen> {
  var horspace = FetchPixels.getPixelWidth(20.0);
  void backToPrev() {
    Constant.backToPrev(context);
  }

  List<ItemBuyQr> listButtonBuyQR = [];

  String? selectedButton = "0";

  List<ItemPaymethod> listPaymethod = [];
  // BANK กับ  QR_PAYMENT
  String? selectedPaymethod = "QR_PAYMENT";

  TextEditingController amountController = TextEditingController();
  double amountValue = 0.0;
  final amountFieldKey = GlobalKey<FormFieldState>();
  FocusNode amountFocusNode = FocusNode();
  // bool _validateAmount = false;

  String textAmountlValid = "Please enter valid name ";

  final List<String> items = [
    'บาท',
  ];
  String? selectedValue;
  List<FileAttachModel> filenameAttachList = [];

  int fundId = 0;
  var minInvest;

  List<Currency> currencyList = [];
  int selectedCurrencyId = 0;
  String selectedCurrencyCode = "";
  String selectedCurrencyName = "";
  CurrencyDeposit selectedCurrency = CurrencyDeposit();

  double selectedInvestAmountValue = 0.0;
  PaymethodModel paymethodItems = PaymethodModel();

  // * Evidence of transfer
  // * หลักฐานการโอน
  List EvidenceTransferList = [];
  List<String> statementAttachList = [];
  List<String> statementAttachPathList = [];

  double investAmountSum = 0.0;

  ModelFundDetail fundDetailData = ModelFundDetail();

  File? image_path;
  ViewModel vm =
      NavigationService.navigatorKey.currentContext!.watch<ViewModel>();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    BuyQrButtonModel bottonItems = BuyQrButtonModel.fromJson(DataJson2.BuyQr);
    listButtonBuyQR = bottonItems.items ?? [];

    // paymethodItems = PaymethodModel.fromJson(DataJson2.paymethod);
    // listPaymethod = paymethodItems.items ?? [];

    // log('Debug list: ${listPaymethod.length}');

    Future.delayed(Duration.zero, () async {
      dynamic arg = (ModalRoute.of(context)?.settings.arguments ??
          <String, dynamic>{}) as Map;
      fundId = arg.containsKey("fundId") ? arg["fundId"] : 0;
      // minInvest = arg.containsKey("minInvest") ? arg["minInvest"] : 0.0;

      // depositVerify();
      FundDepositVerifyHelper()
          .depositVerify(fundId: fundId, isSuitScoreType: true);

      // * get Fund List
      await FectFundCubit().getFundDetail(fundId: fundId).then((value) async {
        // * get Fund List
        await FectFundCubit().getFundDetail(fundId: fundId);
      });

      ModelCurrencys currencysData =
          await ApiSharedThreads().getCurrencyThreads();
      currencyList = currencysData.currencys ?? [];
      int i = 0;
      for (Currency element in currencysData.currencys ?? []) {
        if (i == 0) {
          selectedCurrencyId = element.id ?? 0;
          selectedCurrencyCode = element.code ?? "";
          selectedCurrencyName = element.name ?? "";

          selectedCurrency = CurrencyDeposit(
            id: selectedCurrencyId,
            code: selectedCurrencyCode,
            name: selectedCurrencyName,
          );
        }
        i++;
      }

      // * get Bank Transfer
      FetchApiSharedCubit().getBankTransfer();
      setState(() {});
      await Future.delayed(Duration(milliseconds: 1500), () async {
        fundDetailData = await BlocProvider.of<FundDetailCubit>(
                NavigationService.navigatorKey.currentContext!,
                listen: false)
            .fundDetail;
        // minInvest = 10000.00;
        minInvest = (fundDetailData.isMyFund ?? false
            ? fundDetailData.minInvestNext
            : fundDetailData.minInvest)!;

        ModelInvestAmount investAmountData = BlocProvider.of<InvestAmountCubit>(
                NavigationService.navigatorKey.currentContext!,
                listen: false)
            .investAmount;
        InvestAmountStep? investAmountStep1 =
            investAmountData.investAmountStep1;
        bool isDefault1 = investAmountStep1?.isDefault ?? false;

        InvestAmountStep? investAmountStep2 =
            investAmountData.investAmountStep2;
        bool isDefault2 = investAmountStep2?.isDefault ?? false;

        InvestAmountStep? investAmountStep3 =
            investAmountData.investAmountStep3;
        bool isDefault3 = investAmountStep3?.isDefault ?? false;

        if (isDefault1) {
          selectedInvestAmountValue =
              investAmountStep1?.value?.toDouble() ?? 0.0;
        }

        if (isDefault2) {
          selectedInvestAmountValue =
              investAmountStep2?.value?.toDouble() ?? 0.0;
        }

        if (isDefault3) {
          selectedInvestAmountValue =
              investAmountStep3?.value?.toDouble() ?? 0.0;
        }

        var newFormat = FundHelper()
            .setPriceNumberFormatTwoDigit(price: selectedInvestAmountValue);

        amountController.text = newFormat;
        amountValue = selectedInvestAmountValue;

        FetchApiSharedCubit().getInvestAmount(minInvest: minInvest);

        setState(() {});
      });

      setState(() {});
    });
  }

  // * modal เพิ่มไฟล์
  Future attachFileModal() async {
    return showModalBottomSheet(
        barrierColor: barrierColorModal,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(
              FetchPixels.getPixelHeight(16),
            ),
          ),
        ),
        constraints: BoxConstraints(
          maxWidth: FetchPixels.getPixelWidth(double.infinity),
        ),
        builder: (context) {
          return Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(FetchPixels.getPixelHeight(16)),
                  topRight: Radius.circular(FetchPixels.getPixelHeight(16))),
              color: Repository.primaryScreenColor(context),
            ),
            child: SafeArea(
              child: Wrap(children: [
                Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                          topLeft:
                              Radius.circular(FetchPixels.getPixelHeight(16)),
                          topRight:
                              Radius.circular(FetchPixels.getPixelHeight(16))),
                      // borderRadius:
                      //     BorderRadius.circular(FetchPixels.getPixelHeight(16)),
                      color: Repository.primaryScreenColor(context)),
                  padding: EdgeInsets.symmetric(
                      horizontal: FetchPixels.getPixelHeight(20)),
                  child: Column(
                    children: [
                      getVerSpace(FetchPixels.getPixelHeight(20)),
                      vm.isDark
                          ? getCustomFont(
                              // * เพิ่มเอกสาร
                              context.t.addDocument,
                              18,
                              StylesDark.lightBlueDark,
                              1,
                              fontWeight: FontWeight.w700,
                              textAlign: TextAlign.center,
                              txtHeight: FetchPixels.getPixelHeight(1.3),
                            )
                          : getCustomLinearGradientFont(
                              // * เพิ่มเอกสาร
                              context.t.addDocument,
                              18,
                              1,
                              fontWeight: FontWeight.w700,
                              textAlign: TextAlign.center,
                              txtHeight: FetchPixels.getPixelHeight(1.3),
                            ),
                      getVerSpace(FetchPixels.getPixelHeight(20)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        // crossAxisAlignment: CrossAxisAlignment.center,
                        // mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          // GestureDetector(
                          //   onTap: () async {
                          //     FilePickerResult? result =
                          //         await FilePicker.platform.pickFiles();

                          //     if (result != null) {
                          //       File file = File(
                          //         result.files.single.path!,
                          //       );
                          //       XFile files = XFile(
                          //         result.files.single.path!,
                          //       );
                          //       debugPrint("FilePicker file : $file");
                          //       debugPrint("FilePicker file path : ${file.path}");
                          //       debugPrint("FilePicker file path : ${file.path}");

                          //       bool uploadSizePass = false;
                          //       bool uploadTypePass = false;

                          //       // * Check limit file
                          //       double fileSize = await UploadFileHelper()
                          //           .checkFileSize(context: context, file: files);

                          //       if (fileSize > 10) {
                          //         uploadSizePass = false;
                          //       } else {
                          //         uploadSizePass = true;
                          //       }

                          //       // * check type file
                          //       bool typeFile = await UploadFileHelper()
                          //           .checkTypeFile(context: context, file: files);
                          //       if (!typeFile) {
                          //         uploadTypePass = false;
                          //       } else {
                          //         uploadTypePass = true;
                          //       }

                          //       if (uploadSizePass && uploadTypePass) {
                          //         Navigator.pop(context);
                          //         // setState(() {
                          //         //   isLoading = true;
                          //         // });
                          //         String fileName = file.path.split("/").last;

                          //         debugPrint("FilePicker fileName : ${fileName}");

                          //         // String itemFilename = await ApiSharedThreads()
                          //         //     .uploadThreads(file);

                          //         // setState(() {
                          //         //   isLoading = false;
                          //         // });

                          //         // if (itemFilename.isNotEmpty) {
                          //         statementAttachPathList.add(file.path);
                          //         statementAttachList.add(fileName);
                          //         FileAttachModel item = FileAttachModel(
                          //           // * success
                          //           name: fileName,
                          //           status: "success",
                          //           size: "${fileSize.toStringAsFixed(2)}",
                          //         );
                          //         filenameAttachList.add(item);
                          //         // }
                          //       }

                          //       setState(() {});

                          //       Navigator.pop(context);
                          //     } else {
                          //       // User canceled the picker
                          //     }
                          //   },
                          //   child: Icon(
                          //     Icons.file_copy,
                          //     size: 40,
                          //     color: merkleBlueColor,
                          //   ),
                          // ),
                          GestureDetector(
                            onTap: () async {
                              bool hasAccess =
                                  await Gal.hasAccess(toAlbum: false);
                              await Gal.requestAccess(toAlbum: true);
                              if (!hasAccess) {
                                // * permission photo
                                await ToolsHelper().checkPermissionPhoto();
                                // await ToolsHelper().checkPermissionCamera();
                              }

                              ImagePicker picker = ImagePicker();

                              // Pick an image.
                              XFile? image = await picker.pickImage(
                                  source: ImageSource.gallery);

                              if (image != null) {
                                debugPrint(
                                    "Pick image name path : ${image.path}");

                                bool uploadSizePass = false;
                                bool uploadTypePass = false;

                                // * Check limit file
                                double fileSize = await UploadFileHelper()
                                    .checkFileSize(
                                        context: context, file: image);

                                if (fileSize > 10) {
                                  uploadSizePass = false;
                                } else {
                                  uploadSizePass = true;
                                }

                                // * check type file
                                bool typeFile = await UploadFileHelper()
                                    .checkTypeFile(
                                        context: context, file: image);
                                if (!typeFile) {
                                  uploadTypePass = false;
                                } else {
                                  uploadTypePass = true;
                                }

                                if (uploadSizePass && uploadTypePass) {
                                  Navigator.pop(context);
                                  // setState(() {
                                  //   isLoading = true;
                                  // });
                                  File file = File(image.path);
                                  image_path = File(image.path);
                                  // String itemFilename = await ApiSharedThreads()
                                  //     .uploadThreads(file);
                                  debugPrint("Pick image : $image");
                                  String fileName = image.path.split("/").last;

                                  // if (itemFilename.isNotEmpty) {
                                  statementAttachPathList.add(file.path);
                                  statementAttachList.add(fileName);
                                  FileAttachModel item = FileAttachModel(
                                    // * failed
                                    name: fileName,
                                    status: "success",
                                    size: "${fileSize.toStringAsFixed(2)}",
                                  );
                                  filenameAttachList.add(item);
                                  // }
                                  // setState(() {
                                  //   isLoading = false;
                                  // });
                                }

                                setState(() {});
                              }
                            },
                            child: Column(
                              children: [
                                Icon(
                                  Icons.image,
                                  size: 40,
                                  color: Repository.darkLightblueMerkleBlue(
                                      context),
                                ),
                                getCustomFont(
                                    NavigationService
                                        .navigatorKey.currentContext!.t.image,
                                    16,
                                    Repository.darkPlatinumBlackColor(context),
                                    1)
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () async {
                              // * permission camera
                              await ToolsHelper().checkPermissionCamera();

                              ImagePicker picker = ImagePicker();

                              // Pick an image.
                              XFile? image = await picker.pickImage(
                                  source: ImageSource.camera);
                              // image.name
                              image_path = File(image!.path);
                              debugPrint("Pick camera : $image");
                              String fileName = image.path.split("/").last;

                              // * add file to statement attatch

                              File file = File(image.path);

                              bool uploadSizePass = false;
                              bool uploadTypePass = false;

                              // * Check limit file
                              double fileSize = await UploadFileHelper()
                                  .checkFileSize(context: context, file: image);

                              if (fileSize > 10) {
                                uploadSizePass = false;
                              } else {
                                uploadSizePass = true;
                              }

                              // * check type file
                              bool typeFile = await UploadFileHelper()
                                  .checkTypeFile(context: context, file: image);
                              if (!typeFile) {
                                uploadTypePass = false;
                              } else {
                                uploadTypePass = true;
                              }

                              if (uploadSizePass && uploadTypePass) {
                                // Navigator.pop(context);
                                // setState(() {
                                //   isLoading = true;
                                // });
                                // String itemFilename =
                                //     await ApiSharedThreads().uploadThreads(file);

                                // setState(() {
                                //   isLoading = false;
                                // });

                                // if (itemFilename.isNotEmpty) {
                                statementAttachPathList.add(file.path);
                                statementAttachList.add(fileName);
                                FileAttachModel item = FileAttachModel(
                                  // * success
                                  name: fileName,
                                  status: "success",
                                  size: "${fileSize.toStringAsFixed(2)}",
                                );
                                filenameAttachList.add(item);
                                // }
                              }

                              setState(() {});
                              Navigator.pop(context);
                            },
                            child: Column(
                              children: [
                                Icon(
                                  Icons.camera_alt,
                                  size: 40,
                                  color: Repository.darkLightblueMerkleBlue(
                                      context),
                                ),
                                getCustomFont(
                                    NavigationService
                                        .navigatorKey.currentContext!.t.camera,
                                    16,
                                    Repository.darkPlatinumBlackColor(context),
                                    1)
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ]),
            ),
          );
        },
        context: context);
  }

  Widget listFilenameWidget() {
    return filenameAttachList.isNotEmpty
        ? Container(
            // height: FetchPixels.getPixelHeight(100),
            child: ListView.builder(
                // scrollDirection: Axis.vertical,
                physics: const NeverScrollableScrollPhysics(),
                // shrinkWrap: false,
                padding: EdgeInsets.all(0),
                shrinkWrap: true,
                itemCount: filenameAttachList.length,
                itemBuilder: (BuildContext context, int index) {
                  FileAttachModel fileItem = filenameAttachList[index];
                  return itemBoxFilename(
                    filename: fileItem.name,
                    status: fileItem.status,
                    index: index,
                    size: fileItem.size,
                  );
                }),
          )
        : SizedBox();
  }

  Widget itemBoxFilename({filename = "", status = "", index, size = ""}) {
    return Container(
      padding: EdgeInsets.only(
          left: FetchPixels.getPixelHeight(16),
          right: FetchPixels.getPixelHeight(16),
          top: FetchPixels.getPixelHeight(16),
          bottom: FetchPixels.getPixelHeight(16)),
      decoration: BoxDecoration(
          color: Repository.darkCardColor(context),
          // color: "#F9FAFC".toColor(),
          boxShadow: [
            BoxShadow(
                color: shadowColor, blurRadius: 23, offset: const Offset(0, 7))
          ],
          borderRadius: BorderRadius.circular(FetchPixels.getPixelHeight(12))),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (status == "success") ...[
                  getSvgImage(
                    "merkle/done.svg",
                    color: Repository.iconColor(context),
                  ),
                ],
                if (status == "failed") ...[
                  getSvgImage(
                    "merkle/refresh.svg",
                    color: Repository.iconColor(context),
                  ),
                ],
                getHorSpace(FetchPixels.getPixelHeight(16)),
                GestureDetector(
                  onTap: () {
                    increaseModal().displayImageBottomSheet(context, () {
                      Navigator.pop(context);
                    }, imagePath: image_path!);
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: FetchPixels.getPixelHeight(190),
                        child: getCustomFont(filename, 13,
                            Repository.darkPlatinumMerkleblueColor(context), 3,
                            overflow: TextOverflow.clip,
                            fontWeight: FontWeight.w400),
                      ),
                      if (status == "success") ...[
                        getVerSpace(FetchPixels.getPixelHeight(5)),
                        if (size != "") ...[
                          getCustomFont("$size MB", 13, merkleGrey40Color, 1,
                              fontWeight: FontWeight.w400),
                        ],
                      ],
                      if (status == "failed") ...[
                        getVerSpace(FetchPixels.getPixelHeight(5)),
                        getCustomFont(
                            "อัพโหลดไม่สำเร็จ", 13, merkleErrorColor, 1,
                            fontWeight: FontWeight.w400),
                      ],
                    ],
                  ),
                )
              ],
            ),
          ),
          SizedBox(
            width: FetchPixels.getPixelHeight(25),
            height: FetchPixels.getPixelHeight(25),
            child: GestureDetector(
              onTap: () async {
                RemoveBottomSheet().removeFileBottomSheet(context, () {
                  filenameAttachList.removeAt(index);
                  statementAttachList.removeAt(index);
                  statementAttachPathList.removeAt(index);
                  Navigator.pop(context);
                }).then((value) {
                  setState(() {});
                });
              },
              child: getSvgImage(
                "merkle/trash.svg",
                color: Repository.darkErrorNullColor(context),
              ),
            ),
          )
        ],
      ),
    );
  }

  // Future<void> depositVerify() async {
  //   ModelDepositVerify depositVerify =
  //       await ApiOrderThreads().getDepositVerifyThreads(fundId: fundId);

  //   if (depositVerify.status != null) {
  //     bool depositVerifyStatus = depositVerify.status ?? false;
  //     bool isPincondeStatus = depositVerify.isPinconde ?? false;

  //     // ไป * KYC
  //     if (!depositVerifyStatus) {
  //       GeneralBottomSheet().failedBlockBottomSheet(
  //         context,
  //         () {
  //           Constant.sendToNext(
  //             context,
  //             Routes.kycProceedScreen,
  //           );
  //         },
  //         tiltle: "ท่านไม่สามารถลงทุนได้",
  //         detail:
  //             "ท่านไม่สามารถลงทุนได้\nเนื่องจากท่านยืนยันตนยังไม่เสร็จสมบูรณ์\nกรุณายืนยันตัวตนให้เสร็จสมบูรณ์",
  //       );
  //     }

  //     // ไป * KYC
  //     if (isPincondeStatus) {
  //       GeneralBottomSheet().failedBlockBottomSheet(
  //         context,
  //         () {
  //           Constant.sendToNext(
  //             context,
  //             Routes.kycProceedScreen,
  //           );
  //         },
  //         tiltle: "ท่านไม่สามารถลงทุนได้",
  //         detail:
  //             "ท่านไม่สามารถลงทุนได้\nเนื่องจากท่านกรอกรหัสผิดเกิน 3 ครั้ง\nกรุณาติดต่อ admin",
  //       );
  //     }
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    // BANK ||  QR_PAYMENT
    paymethodItems = PaymethodModel.fromJson({
      "items": [
        {"paymethod": "QR Code", "id": 0, "value": "QR_PAYMENT"},
        {"paymethod": context.t.transfermoney, "id": 1, "value": "BANK"},
      ]
    });
    listPaymethod = paymethodItems.items ?? [];
    return PopScope(
      canPop: false,
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: Stack(
          children: [
            Column(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () {
                      setState(() {});
                      FocusManager.instance.primaryFocus?.unfocus();
                    },
                    child: Container(
                      width: double.infinity,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                        color: Repository.primaryScreenColor(context),
                      ),
                      child: getPaddingWidget(
                        EdgeInsets.symmetric(horizontal: 0),
                        Column(
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: [
                                    Container(
                                      height: FetchPixels.getPixelHeight(390),
                                      decoration: vm.isDark
                                          ? BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.vertical(
                                                bottom: Radius.circular(25.0),
                                              ),
                                              color:
                                                  Repository.primaryScreenColor(
                                                      context),
                                            )
                                          : const BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.vertical(
                                                bottom: Radius.circular(25.0),
                                              ),
                                              gradient: LinearGradient(
                                                begin: Alignment.topLeft,
                                                end: Alignment.centerRight,
                                                stops: [0, 0.2, 0.6, 1.0],
                                                colors: <Color>[
                                                  Color(0xff03002E),
                                                  Color(0xff020E41),
                                                  Color(0xff103A8C),
                                                  Color(0xff09AF9F),
                                                ],
                                              ),
                                            ),
                                      child: Column(
                                        children: [
                                          getVerSpace(
                                              FetchPixels.getPixelHeight(68)),
                                          Stack(
                                            fit: StackFit.passthrough,
                                            children: [
                                              IconButton(
                                                onPressed: () {
                                                  backToPrev();
                                                },
                                                icon: arrowBackWidget(),
                                              ),
                                              Align(
                                                alignment: Alignment.center,
                                                child: Container(
                                                  margin:
                                                      EdgeInsets.only(top: 8),
                                                  child: getCustomFont(
                                                    context.t
                                                        .increaseStrategicCapital,
                                                    22,
                                                    Colors.white,
                                                    1,
                                                    fontWeight: FontWeight.w700,
                                                    textAlign: TextAlign.center,
                                                  ),
                                                ),
                                              )
                                            ],
                                          ),
                                          // getVerSpace(FetchPixels.getPixelHeight(8)),
                                          Container(
                                              margin: EdgeInsets.only(top: 16),
                                              child: cardDetailOrderWidget()),
                                        ],
                                      ),
                                    ),
                                    getVerSpace(
                                        FetchPixels.getPixelHeight(20.0)),
                                    getPaddingWidget(
                                        EdgeInsets.symmetric(
                                            horizontal: horspace),
                                        Column(
                                          children: [
                                            Row(
                                              children: [
                                                // เพิ่มทุนกลยุทธ์
                                                vm.isDark
                                                    ? getCustomFont(
                                                        context.t
                                                            .increaseStrategicCapital,
                                                        18,
                                                        fontGreen,
                                                        2,
                                                        fontWeight:
                                                            FontWeight.w700)
                                                    : getCustomLinearGradientFont(
                                                        context.t
                                                            .increaseStrategicCapital,
                                                        18,
                                                        2,
                                                        fontWeight:
                                                            FontWeight.w700)
                                              ],
                                            ),
                                            getVerSpace(
                                                FetchPixels.getPixelHeight(
                                                    10.0)),
                                            addIncrease(),
                                            // buttonBuyQr(
                                            //     selectedDefault: selectedButton,
                                            //     items: listButtonBuyQR,
                                            //     onTap: (_) {
                                            //       log("onTap value $_:");
                                            //       setState(() {
                                            //         selectedButton = _;
                                            //       });
                                            //     }),
                                            getVerSpace(
                                                FetchPixels.getPixelHeight(
                                                    20.0)),
                                            currencyRow(context.t.amount,
                                                context.t.currency),
                                            getVerSpace(
                                                FetchPixels.getPixelHeight(
                                                    10.0)),
                                            Row(
                                              children: [
                                                getCustomFont(
                                                    '${context.t.feeForCapitalIncrease}: 1.50 %',
                                                    14,
                                                    Repository
                                                        .darkPlatinumBlackColor(
                                                            context),
                                                    2,
                                                    fontWeight:
                                                        FontWeight.w400),
                                              ],
                                            ),
                                            getVerSpace(
                                                FetchPixels.getPixelHeight(
                                                    20.0)),
                                            Column(
                                              children: [
                                                Row(
                                                  children: [
                                                    // วิธีชำระเงิน
                                                    getCustomFont(
                                                        context.t.paymentMethod,
                                                        18,
                                                        Repository
                                                            .darkGreenBlueColor(
                                                                context),
                                                        2,
                                                        fontWeight:
                                                            FontWeight.w700),
                                                  ],
                                                ),
                                                getVerSpace(
                                                    FetchPixels.getPixelHeight(
                                                        10.0)),
                                                paymethodRadio(
                                                    selectedDefault:
                                                        selectedPaymethod,
                                                    items: listPaymethod,
                                                    onTap: (_) {
                                                      log("onTap value $_:");
                                                      setState(() {
                                                        selectedPaymethod = _;
                                                      });
                                                    }),
                                                getVerSpace(
                                                    FetchPixels.getPixelHeight(
                                                        16.0)),
                                              ],
                                            ),
                                            if (selectedPaymethod ==
                                                "QR_PAYMENT") ...[
                                              qrCodeWidget(),
                                            ] else ...[
                                              bankTransferWidget(),
                                              // Text("xxxx"),
                                            ],
                                            // getVerSpace(
                                            //     FetchPixels.getPixelHeight(
                                            //         16.0)),

                                            if (selectedPaymethod ==
                                                "QR_PAYMENT") ...[
                                              getVerSpace(
                                                  FetchPixels.getPixelHeight(
                                                      32.0)),
                                              // ยืนยัน

                                              vm.isDark
                                                  ? getPaddingWidget(
                                                      EdgeInsets.symmetric(
                                                          horizontal: 0),
                                                      getButton(
                                                        context, fontGreen,
                                                        context.t.confirm,
                                                        Colors.black,
                                                        () async {
                                                          if (amountValue > 0) {
                                                            // if (selectedInvestAmountValue > 0.0) {
                                                            // * payment confirm
                                                            if (selectedPaymethod ==
                                                                "QR_PAYMENT") {
                                                              paymentConfirm();
                                                            }
                                                            // }
                                                          }
                                                        },
                                                        16,
                                                        isBorder: true,
                                                        borderColor:
                                                            merklefontGreen,
                                                        borderWidth: 1.5,
                                                        weight: FontWeight.w600,
                                                        buttonHeight: FetchPixels
                                                            .getPixelHeight(FetchPixels
                                                                    .isMobile
                                                                ? 60
                                                                : 60 -
                                                                    TabletSizeConfig()
                                                                        .tabletHeightBtn()),
                                                        borderRadius: BorderRadius
                                                            .circular(FetchPixels
                                                                .getPixelHeight(
                                                                    15)),
                                                        // buttonHeight: FetchPixels.getPixelHeight(60)
                                                      ))
                                                  : getPaddingWidget(
                                                      EdgeInsets.symmetric(
                                                          horizontal: 0),
                                                      getLinearGradientButton(
                                                        context,
                                                        context.t.confirm,
                                                        Colors.white,
                                                        () async {
                                                          if (amountValue > 0) {
                                                            // if (selectedInvestAmountValue > 0.0) {
                                                            // * payment confirm
                                                            if (selectedPaymethod ==
                                                                "QR_PAYMENT") {
                                                              paymentConfirm();
                                                            }
                                                            // }
                                                          }
                                                        },
                                                        16,
                                                        weight: FontWeight.w600,
                                                        borderRadius: BorderRadius
                                                            .circular(FetchPixels
                                                                .getPixelHeight(
                                                                    15)),
                                                        buttonHeight:
                                                            FetchPixels
                                                                .getPixelHeight(
                                                                    60),
                                                        isLinearGradient: true,
                                                        linearGradient: (amountValue >
                                                                0)
                                                            ? linearGradientBnt
                                                            : linearDisableGradientBnt,
                                                      )),
                                            ] else ...[
                                              getVerSpace(
                                                  FetchPixels.getPixelHeight(
                                                      32.0)),
                                              vm.isDark
                                                  ? getPaddingWidget(
                                                      EdgeInsets.symmetric(
                                                          horizontal: 0),
                                                      getButton(
                                                        context,
                                                        filenameAttachList
                                                                    .isNotEmpty &&
                                                                amountValue > 0
                                                            ? fontGreen
                                                            : grey40,
                                                        context.t.confirm,
                                                        Colors.black,
                                                        () async {
                                                          if (amountValue > 0) {
                                                            if (filenameAttachList
                                                                .isNotEmpty) {
                                                              paymentConfirm();
                                                            }
                                                          }
                                                        },
                                                        16,
                                                        isBorder: true,
                                                        borderColor:
                                                            filenameAttachList
                                                                        .isNotEmpty &&
                                                                    amountValue >
                                                                        0
                                                                ? merklefontGreen
                                                                : grey40,
                                                        borderWidth: 1.5,
                                                        weight: FontWeight.w600,
                                                        buttonHeight: FetchPixels
                                                            .getPixelHeight(FetchPixels
                                                                    .isMobile
                                                                ? 60
                                                                : 60 -
                                                                    TabletSizeConfig()
                                                                        .tabletHeightBtn()),
                                                        borderRadius: BorderRadius
                                                            .circular(FetchPixels
                                                                .getPixelHeight(
                                                                    15)),
                                                        // buttonHeight: FetchPixels.getPixelHeight(60)
                                                      ))
                                                  :
                                                  // ยืนยัน
                                                  getPaddingWidget(
                                                      EdgeInsets.symmetric(
                                                          horizontal: 0),
                                                      getLinearGradientButton(
                                                        context,
                                                        context.t.confirm,
                                                        Colors.white,
                                                        () async {
                                                          if (amountValue > 0) {
                                                            if (filenameAttachList
                                                                .isNotEmpty) {
                                                              paymentConfirm();
                                                            }
                                                          }
                                                        },
                                                        16,
                                                        weight: FontWeight.w600,
                                                        borderRadius: BorderRadius
                                                            .circular(FetchPixels
                                                                .getPixelHeight(
                                                                    15)),
                                                        buttonHeight:
                                                            FetchPixels
                                                                .getPixelHeight(
                                                                    60),
                                                        isLinearGradient: true,
                                                        linearGradient: filenameAttachList
                                                                    .isNotEmpty &&
                                                                amountValue > 0
                                                            ? linearGradientBnt
                                                            : linearDisableGradientBnt,
                                                      )),
                                            ],
                                            getVerSpace(
                                                FetchPixels.getPixelHeight(
                                                    40.0)),
                                          ],
                                        )),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> paymentConfirm() async {
    // var newFormat = formatter.format(selectedInvestAmountValue);
    // if (amountValue < 0.0) {
    //   amountValue = double.parse(amountController.text.replaceAll(",", ""));
    // }
    var newFormat =
        FundHelper().setPriceNumberFormatTwoDigit(price: amountValue);

    DateTime now = DateTime.now();
    String dateTimeIncrease = formatterServerHelper(now);
    // filenameAttachList

    List payInImage = [];

    if (selectedPaymethod == "BANK") {
      payInImage = statementAttachPathList;
    }
    ModelSaveDepositFund saveDeposit = ModelSaveDepositFund(
      price: amountValue,
      currency: selectedCurrency,
      paymentType: selectedPaymethod,
      payInImage: payInImage,
      pincode: "",
      acceptHighRiskAt: dateTimeIncrease,
    );

    ModelFundDetail fundDetailData = await BlocProvider.of<FundDetailCubit>(
            NavigationService.navigatorKey.currentContext!,
            listen: false)
        .fundDetail;

    ConfirmBuyQrBottomSheet().confirmBuyQrBottomSheetModal(
      context,
      () async {
        backToPrev();
        await Future.delayed(Duration(milliseconds: 400));
        padNumberBottomSheet(
          context,
          saveDeposit: saveDeposit,
          fundId: fundId,
        );
      },
      amountTotal: newFormat.toString(),
      saveDeposit: saveDeposit,
      fundDetailData: fundDetailData,
    );
  }

  Widget cardDetailOrderWidget() {
    return BlocBuilder<FundDetailCubit, FundDetailState>(
        builder: (context, state) {
      if (state is FundDetailLoading) {
        return defaultCardLoadingWidget();
      }

      if (state is FundDetailLoaded) {
        ModelFundDetail fundDetail = state.contents;
        String title = fundDetail.title ?? "";
        String subTitle = fundDetail.subTitle ?? "";
        // bool isShowRemark = fundDetail.isShowRemark ?? false;
        // String remark = fundDetail.remark ?? "";

        // var profit = fundDetail.profit;
        var profitType = fundDetail.profitType;

        // String profitText = FundHelper()
        //     .setProfitText(profitType: profitType, profitText: profit);
        Color profileColor =
            FundHelper().setProfitColor(profitType: profitType);

        // bool isActive = fundDetail.isActive ?? false;
        String profitPercent = fundDetail.profitPercent ?? "";
        bool isMyFundDetail = fundDetail.isMyFund ?? false;
        bool isRecommend = fundDetail.isRecommend ?? false;
        bool isFavorite = fundDetail.isFavorite ?? false;
        var saleDate = fundDetail.saleDate;

        var investmentPriceText = "";
        var costPriceText = "";
        var marketPriceText = "";
        var navPriceText = "";

        var investmentPrice = fundDetail.investmentPrice;
        var costPrice = fundDetail.costPrice;
        var marketPrice = fundDetail.marketPrice;
        var navPrice = fundDetail.navPrice;

        if (investmentPrice == null) {
          investmentPriceText = "0.00";
        } else {
          if (investmentPrice > 0) {
            investmentPriceText = FundHelper()
                .setPriceNumberFormatTwoDigit(price: investmentPrice ?? 0);
          } else {
            investmentPriceText = "0.00";
          }
        }

        if (costPrice == null) {
          costPriceText = "0.00";
        } else {
          if (costPrice > 0) {
            costPriceText = FundHelper()
                .setPriceNumberFormatTwoDigit(price: costPrice ?? 0);
          } else {
            costPriceText = "0.00";
          }
        }

        if (marketPrice == null) {
          marketPriceText = "0.00";
        } else {
          if (marketPrice > 0) {
            marketPriceText = FundHelper()
                .setPriceNumberFormatTwoDigit(price: marketPrice ?? 0);
          } else {
            marketPriceText = "0.00";
          }
        }

        if (navPrice == null) {
          navPriceText = "0.0000";
        } else {
          if (navPrice > 0) {
            navPriceText = FundHelper()
                .setPriceNumberFormatFourDigit(price: navPrice ?? 0);
          } else {
            navPriceText = "0.0000";
          }
        }

        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // getVerSpace(FetchPixels.getPixelHeight(56)),
            Container(
                margin: isMyFundDetail
                    ? EdgeInsets.only(
                        top: 0,
                      )
                    : EdgeInsets.only(top: 0),
                alignment: Alignment.center,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // getVerSpace(FetchPixels.getPixelHeight(25.0)),
                    cardDetailOrder(
                      title,
                      subTitle,
                      "$profitPercent",
                      [
                        if (isMyFundDetail) ...[
                          textBelowCard(
                            '${context.t.investmentAmount}',
                            "$investmentPriceText",
                            ' ${context.t.unit}',
                            Repository.darkPlatinumGreyColor(context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                          ),
                          textBelowCard(
                            '${context.t.costValue}',
                            "$costPriceText",
                            ' ${context.t.baht}',
                            Repository.darkPlatinumGreyColor(context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                          ),
                          textBelowCard(
                            '${context.t.presentvalue}',
                            "$marketPriceText",
                            ' ${context.t.baht}',
                            Repository.darkPlatinumGreyColor(context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                          ),
                        ],

                        if (!isMyFundDetail) ...[
                          textBelowCard(
                            "",
                            "",
                            "",
                            Repository.darkPlatinumGreyColor(context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                          ),
                        ],
                        if (!isMyFundDetail) ...[
                          textBelowCard(
                            '${context.t.valueAsOfdate}',
                            "$saleDate",
                            '',
                            Repository.darkPlatinumGreyColor(context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                          ),
                        ],
                        textBelowCard(
                          '${context.t.currentNAVPrice}',
                          "$navPriceText",
                          '  ${context.t.baht}',
                          Repository.darkPlatinumGreyColor(context),
                          Repository.darkMerkleblueDarkMerkleBlueColor(context),
                          Repository.darkMerkleblueDarkMerkleBlueColor(context),
                        ),

                        if (!isMyFundDetail) ...[
                          textBelowCard(
                            "",
                            "",
                            "",
                            Repository.darkPlatinumGreyColor(context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                          ),
                        ],
                        // if (isShowRemark) ...[
                        //   getPaddingWidget(
                        //       EdgeInsets.symmetric(horizontal: horspace),
                        //       getCustomFont("$remark", 13, grey40, 3))
                        // ],
                      ],
                      isFavorite: isFavorite,
                      isRecommend: isRecommend,
                      isMyFundDetail: isMyFundDetail,
                      percentageColor: profileColor,
                    )
                  ],
                )),
            // getVerSpace(25.0),
          ],
        );
      }

      return defaultCardWidget();
    });
  }

  Widget defaultCardWidget() {
    return Column(
      children: [
        Container(
            alignment: Alignment.center,
            child: Column(
              children: [
                // getVerSpace(FetchPixels.getPixelHeight(25.0)),
                cardDetailOrder(
                  "",
                  "",
                  "",
                  [
                    textBelowCard(
                      '${context.t.investmentAmount}',
                      "",
                      '',
                      Repository.darkPlatinumGreyColor(context),
                      Repository.darkMerkleblueDarkMerkleBlueColor(context),
                      Repository.darkMerkleblueDarkMerkleBlueColor(context),
                    ),
                    textBelowCard(
                      '${context.t.costValue}',
                      "",
                      '',
                      Repository.darkPlatinumGreyColor(context),
                      Repository.darkMerkleblueDarkMerkleBlueColor(context),
                      Repository.darkMerkleblueDarkMerkleBlueColor(context),
                    ),
                    textBelowCard(
                      '${context.t.presentvalue}',
                      "",
                      '',
                      Repository.darkPlatinumGreyColor(context),
                      Repository.darkMerkleblueDarkMerkleBlueColor(context),
                      Repository.darkMerkleblueDarkMerkleBlueColor(context),
                    ),
                    textBelowCard(
                      '${context.t.currentNAVPrice}',
                      "",
                      '',
                      Repository.darkPlatinumGreyColor(context),
                      Repository.darkMerkleblueDarkMerkleBlueColor(context),
                      Repository.darkMerkleblueDarkMerkleBlueColor(context),
                    ),
                  ],
                  isFavorite: false,
                  isRecommend: false,
                  isMyFundDetail: false,
                )
              ],
            )),
        getVerSpace(25.0),
      ],
    );
  }

  Widget defaultCardLoadingWidget() {
    return Column(
      children: [
        Stack(
          children: [
            Container(
              alignment: Alignment.center,
              child: Column(
                children: [
                  // getVerSpace(FetchPixels.getPixelHeight(25.0)),
                  cardDetailOrder(
                    "",
                    "",
                    "",
                    [
                      textBelowCard(
                        '',
                        "",
                        '',
                        Repository.darkPlatinumGreyColor(context),
                        Repository.darkMerkleblueDarkMerkleBlueColor(context),
                        Repository.darkMerkleblueDarkMerkleBlueColor(context),
                      ),
                      textBelowCard(
                        '',
                        "",
                        '',
                        Repository.darkPlatinumGreyColor(context),
                        Repository.darkMerkleblueDarkMerkleBlueColor(context),
                        Repository.darkMerkleblueDarkMerkleBlueColor(context),
                      ),
                      textBelowCard(
                        '',
                        "",
                        '',
                        Repository.darkPlatinumGreyColor(context),
                        Repository.darkMerkleblueDarkMerkleBlueColor(context),
                        Repository.darkMerkleblueDarkMerkleBlueColor(context),
                      ),
                      textBelowCard(
                        '',
                        "",
                        '',
                        Repository.darkPlatinumGreyColor(context),
                        Repository.darkMerkleblueDarkMerkleBlueColor(context),
                        Repository.darkMerkleblueDarkMerkleBlueColor(context),
                      ),
                    ],
                    isFavorite: false,
                    isRecommend: false,
                    isMyFundDetail: false,
                  )
                ],
              ),
            ),
            Positioned.fill(
              child: Align(
                alignment: Alignment.center,
                child: loadingProcessSystemWidget(),
              ),
            ),
          ],
        ),
        getVerSpace(25.0),
      ],
    );
  }

  Widget bankTransferWidget() {
    return BlocBuilder<BankTransferCubit, BankTransferState>(
      builder: (context, state) {
        if (state is BankTransferLoaded) {
          ModelBankTransfer bankTransfer = state.contents;
          String name = bankTransfer.bankDetail?.name ?? "";
          String account = bankTransfer.bankDetail?.account ?? "";
          String fullNameTh = bankTransfer.bankDetail?.fullNameTh ?? "";
          String fullNameEn = bankTransfer.bankDetail?.fullNameEn ?? "";
          String logoImage = bankTransfer.bankDetail?.logoImage ?? "";
          return Column(
            children: [
              Row(
                children: [
                  vm.isDark
                      ? getCustomFont('การชำระเงิน', 16, fontGreen, 2,
                          fontWeight: FontWeight.w600)
                      : getCustomLinearGradientFont('การชำระเงิน', 16, 2,
                          fontWeight: FontWeight.w600),
                ],
              ),
              getVerSpace(FetchPixels.getPixelHeight(8.0)),
              Row(
                children: [
                  // FetchPixels.isMobile
                  //     ? getAssetImage('merkle/scb_logo_buyslip.png')
                  //     : getAssetImage('merkle/scb_logo_buyslip.png',
                  //         width: 30, height: 30),
                  FetchPixels.isMobile
                      ? CachedNetworkImage(
                          imageUrl: logoImage,
                          width: FetchPixels.getPixelHeight(30.0),
                          height: FetchPixels.getPixelHeight(30.0),
                          cacheKey: DateTime.now().minute.toString(),
                          errorWidget: (context, url, error) => SizedBox(),
                        )
                      : CachedNetworkImage(
                          imageUrl: logoImage,
                          width: FetchPixels.getPixelHeight(30.0),
                          height: FetchPixels.getPixelHeight(30.0),
                          cacheKey:
                              DateTime.now().microsecondsSinceEpoch.toString(),
                          errorWidget: (context, url, error) => SizedBox(),
                        ),
                  getHorSpace(FetchPixels.getPixelWidth(8)),
                  getCustomFont(
                      name, 15, Repository.darkWhiteBlackColor(context), 2,
                      fontWeight: FontWeight.w600)
                ],
              ),
              getVerSpace(FetchPixels.getPixelHeight(24.0)),
              // getCustomRowfont(
              //     'เลขที่บัญชี',
              //     Colors.black,
              //     15,
              //     FontWeight.w400,
              //     account,
              //     merkleBlueColor,
              //     15,
              //     FontWeight.w400,
              //     'merkle/copyBuySlip.svg'),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  getCustomFont(
                      NavigationService
                          .navigatorKey.currentContext!.t.accountnumber,
                      16,
                      Repository.darkPlatinumBlackColor(context),
                      2,
                      fontWeight: FontWeight.w400),
                  GestureDetector(
                    onTap: () async {
                      await Clipboard.setData(ClipboardData(
                          text: "${account.replaceAll("-", "")}"));

                      Future.delayed(Duration(milliseconds: 200), () async {
                        toastification.show(
                          context: context,
                          title: Text("คัดลอกสำเร็จ"),
                          icon: SizedBox(),
                          alignment: Alignment.bottomCenter,
                          showProgressBar: false,
                          closeOnClick: false,
                          closeButtonShowType: CloseButtonShowType.onHover,
                          backgroundColor: Colors.white,
                          autoCloseDuration: const Duration(seconds: 2),
                        );
                      });
                    },
                    child: Row(
                      children: [
                        FetchPixels.isMobile
                            ? getSvgImage('merkle/copyBuySlip.svg')
                            : getSvgImage('merkle/copyBuySlip.svg',
                                width: 30, height: 30),
                        getHorSpace(FetchPixels.getPixelWidth(8.0)),
                        getCustomFont(
                            "$account",
                            15,
                            Repository.darkMerkleblueDarkMerkleBlueColor(
                                context),
                            2,
                            fontWeight: FontWeight.w400),
                      ],
                    ),
                  ),
                ],
              ),
              getCustomRowfont(
                  NavigationService.navigatorKey.currentContext!.t.thainame,
                  Repository.darkPlatinumBlackColor(context),
                  16,
                  FontWeight.w400,
                  fullNameTh,
                  Repository.darkMerkleblueDarkMerkleBlueColor(context),
                  16,
                  FontWeight.w400,
                  ''),
              getCustomRowfont(
                  NavigationService.navigatorKey.currentContext!.t.englishname,
                  Repository.darkPlatinumBlackColor(context),
                  16,
                  FontWeight.w400,
                  fullNameEn,
                  Repository.darkMerkleblueDarkMerkleBlueColor(context),
                  16,
                  FontWeight.w400,
                  ''),
              getVerSpace(FetchPixels.getPixelHeight(8.0)),
              Row(
                children: [
                  getRichText(
                      '*',
                      Colors.red,
                      FontWeight.w400,
                      14,
                      context.t.evidenceoftransfer,
                      Repository.darkPlatinumBlackColor(context),
                      FontWeight.w400,
                      14,
                      ''),
                ],
              ),
              getVerSpace(FetchPixels.getPixelHeight(16.0)),
              // //*Loop Files
              // listFilenameWidget(),
              // getVerSpace(FetchPixels.getPixelHeight(8.0)),
              // * แนบไฟล์

              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (filenameAttachList.isEmpty) ...[
                    Container(
                      width: FetchPixels.getPixelHeight(150.0),
                      height: FetchPixels.getPixelHeight(50.0),
                      child: vm.isDark
                          ? getButton(
                              context, Colors.black,
                              context.t.attachmoneytransferslip,
                              fontGreen,
                              () async {
                                await attachFileModal();
                              },
                              13,
                              isBorder: true,
                              borderColor: merklefontGreen,
                              borderWidth: 1.5,
                              weight: FontWeight.w600,
                              buttonHeight: FetchPixels.getPixelHeight(
                                  FetchPixels.isMobile
                                      ? 60
                                      : 60 -
                                          TabletSizeConfig().tabletHeightBtn()),
                              isIcon: true,
                              image: Repository.darkAttachmentColor(context),
                              borderRadius: BorderRadius.circular(
                                  FetchPixels.getPixelHeight(8)),
                              // buttonHeight: FetchPixels.getPixelHeight(60)
                            )
                          : getBorderLinearGradientButton(
                              context,
                              Colors.white,
                              // * เพิ่มเอกสาร
                              context.t.attachmoneytransferslip,
                              () async {
                                await attachFileModal();
                              },
                              13,
                              weight: FontWeight.w600,
                              borderRadius: BorderRadius.circular(
                                  FetchPixels.getPixelHeight(8.0)),
                              isBorder: true,
                              borderColor: Colors.white,
                              borderWidth: 0,
                              linearGradient: linearGradientBnt,
                              isIcon: true,
                              image: "merkle/attach-file.svg",
                            ),
                    ),
                    getVerSpace(FetchPixels.getPixelHeight(8.0)),
                    Row(
                      children: [
                        getCustomFont(
                            '${context.t.fileExtension} .png, .gif, .jpg, jpeg เท่านั้น (${context.t.limit} 10MB)',
                            13,
                            grey40,
                            2,
                            fontWeight: FontWeight.w400),
                      ],
                    ),
                    getVerSpace(FetchPixels.getPixelHeight(16.0)),
                    getVerSpace(FetchPixels.getPixelHeight(10)),
                  ],
                  listFilenameWidget(),
                  getVerSpace(FetchPixels.getPixelHeight(10)),
                  Column(
                    children: [
                      warningText(
                          context.t.warning,
                          firstColor:
                              Repository.darkErrorMerklblueColor(context),
                          context.t.theaccountname,
                          Repository.darkPlatinumErrorColor(context)),
                      getVerSpace(FetchPixels.getPixelHeight(16.0)),
                      warningText(
                          context.t.note,
                          firstColor:
                              Repository.darkPlatinumErrorColor(context),
                          context.t.ifyouincreasedecrease,
                          grey40)
                    ],
                  )
                ],
              )
            ],
          );
        }
        return const SizedBox();
      },
    );
  }

  Widget getCustomRowfont(
      String labelLeft,
      Color labelLeftColor,
      double labelLeftSize,
      FontWeight labelLeftfontWeight,
      String labelRight,
      Color labelRightColor,
      double labelRightSize,
      FontWeight labelRightfontWeight,
      String pathImage) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        getCustomFont(labelLeft, labelLeftSize, labelLeftColor, 2,
            fontWeight: labelLeftfontWeight),
        Row(
          children: [
            if (pathImage == "") ...[
              getCustomFont('', 15, Colors.black, 2),
            ] else ...[
              getSvgImage(pathImage),
            ],
            getHorSpace(FetchPixels.getPixelWidth(8.0)),
            getCustomFont(labelRight, labelRightSize, labelRightColor, 2,
                fontWeight: labelRightfontWeight),
          ],
        ),
      ],
    );
  }

  Widget qrCodeWidget() {
    return Column(
      children: [
        warningText(context.t.warning, context.t.accountNotMatch,
            Repository.darkPlatinumErrorColor(context),
            firstColor: Repository.darkErrorMerklblueColor(context)),
        getVerSpace(FetchPixels.getPixelHeight(16.0)),
        warningText(
          context.t.note,
          firstColor: Repository.darkPlatinumErrorColor(context),
          context.t.ifyouincreasedecrease,
          grey40,
        )
      ],
    );
  }

  Widget dropDown({
    required List<Currency> listData,
    required selectedDefault,
  }) {
    return DropdownButtonHideUnderline(
      child: DropdownButton2<String>(
        isExpanded: true,
        hint: Row(
          children: [
            Expanded(
                child: getCustomFont(context.t.baht, 16, HexColor('#6E768A'), 2,
                    fontWeight: FontWeight.w400)),
          ],
        ),
        items: listData
            .map((Currency item) => DropdownMenuItem<String>(
                  value: item.name,
                  child: getCustomFont(
                      item.name ?? "", 14, HexColor('#6E768A'), 1),
                  // child: Text(
                  //   item.name ?? "",
                  //   style: TextStyle(
                  //     fontSize: 14,
                  //     fontWeight: FontWeight.bold,
                  //     color: HexColor('#6E768A'),
                  //     fontFamily: Constant.fontsFamily,
                  //   ),
                  //   overflow: TextOverflow.ellipsis,
                  // ),
                ))
            .toList(),
        value: selectedDefault,
        onChanged: (String? value) {
          for (Currency element in listData) {
            if (element.name == value) {
              selectedCurrencyId = element.id ?? 0;
              selectedCurrencyCode = element.code ?? "";
              selectedCurrencyName = value ?? "";
            }
          }

          setState(() {
            selectedDefault = value;
          });
        },
        buttonStyleData: ButtonStyleData(
          height: 50,
          width: 82,
          padding: const EdgeInsets.only(left: 14, right: 14),
          decoration: BoxDecoration(
            border:
                Border.all(color: Repository.darkPlatinumWhiteColor(context)),
            borderRadius: BorderRadius.circular(10),
            color: Repository.darkBlackF1F2F4Color(context),
          ),
          elevation: 0,
        ),
        iconStyleData: const IconStyleData(
          icon: Icon(
            Icons.keyboard_arrow_down,
          ),
          iconSize: 14,
          iconEnabledColor: Colors.black,
          iconDisabledColor: Colors.grey,
        ),
        dropdownStyleData: DropdownStyleData(
          maxHeight: 200,
          width: 82,
          decoration: BoxDecoration(
            border:
                Border.all(color: Repository.darkPlatinumWhiteColor(context)),
            borderRadius: BorderRadius.circular(14),
            color: Repository.darkBlackF1F2F4Color(context),
          ),
          // offset: const Offset(-20, 0),
          scrollbarTheme: ScrollbarThemeData(
            radius: const Radius.circular(40),
            thickness: MaterialStateProperty.all<double>(6),
            thumbVisibility: MaterialStateProperty.all<bool>(true),
          ),
        ),
        menuItemStyleData: const MenuItemStyleData(
          height: 40,
          padding: EdgeInsets.only(left: 14, right: 14),
        ),
      ),
    );
  }

  Widget warningText(
      String firstLabel, String secondLabel, Color secondLabelColor,
      {required Color firstColor}) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            getCustomFont(firstLabel, 14, firstColor, 2),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: getMultilineCustomFont(
                secondLabel,
                14,
                secondLabelColor,
                txtHeight: 1.5,
              ),
            )
          ],
        )
      ],
    );
  }

  Widget paymethodRadio({
    title = "",
    required selectedDefault,
    required List<ItemPaymethod> items,
    required Function onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      // crossAxisAlignment: CrossAxisAlignment.baseline,
      // textBaseline: TextBaseline.alphabetic,
      children: items.map((dataInList) {
        var paymethod = dataInList.paymethod;
        var value = dataInList.value;
        var index = items.indexOf(dataInList);

        return Expanded(
          child: GestureDetector(
            onTap: () => onTap(value),
            child: Container(
              width: FetchPixels.getPixelWidth(double.infinity),
              height: FetchPixels.getPixelHeight(56),
              decoration: BoxDecoration(
                border: selectedDefault == value
                    ? Border.all(color: merkleTealColor)
                    : Border.all(color: HexColor('#BEC4CD')),
                borderRadius: const BorderRadius.all(
                  Radius.circular(10.0),
                ),
              ),
              padding: EdgeInsets.symmetric(
                horizontal: horspace,
              ),
              alignment: Alignment.center,
              margin: index == 0
                  ? EdgeInsets.only(right: FetchPixels.getPixelHeight(4))
                  : EdgeInsets.only(left: FetchPixels.getPixelHeight(4)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  getSvgImage(
                    selectedDefault == value
                        ? Repository.darkActiveBlackColor(context)
                        : Repository.darkInActiveBlackColor(context),
                    // 'merkle/active_radio.svg',
                    height: FetchPixels.getPixelHeight(24),
                    width: FetchPixels.getPixelHeight(24),
                  ),
                  getHorSpace(FetchPixels.getPixelHeight(10.0)),
                  getCustomFont("$paymethod", 16,
                      Repository.darkPlatinumBlackColor(context), 2),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget addIncrease() {
    return BlocBuilder<InvestAmountCubit, InvestAmountState>(
      builder: (context, state) {
        if (state is InvestAmountLoaded) {
          ModelInvestAmount investAmount = state.contents;
          InvestAmountStep? investAmountStep1 = investAmount.investAmountStep1;
          String investAmountStepName1 = investAmountStep1?.name ?? "";
          var investAmountStepValue1 = investAmountStep1?.value;
          // bool investAmountStepIsDefault1 =
          //     investAmountStep1?.isDefault ?? false;
          // investAmountSum = investAmountStepValue1;

          InvestAmountStep? investAmountStep2 = investAmount.investAmountStep2;
          String investAmountStepName2 = investAmountStep2?.name ?? "";
          var investAmountStepValue2 = investAmountStep2?.value;
          // bool investAmountStepIsDefault2 =
          //     investAmountStep2?.isDefault ?? false;

          InvestAmountStep? investAmountStep3 = investAmount.investAmountStep3;
          String investAmountStepName3 = investAmountStep3?.name ?? "";
          var investAmountStepValue3 = investAmountStep3?.value;
          // bool investAmountStepIsDefault3 =
          //     investAmountStep3?.isDefault ?? false;

          var investAmountStepName1Text = "";
          var investAmountStepName2Text = "";
          var investAmountStepName3Text = "";

          investAmountStepName1Text = FundHelper()
              .setPriceNumberFormatTwoDigit(price: investAmountStepValue1);
          investAmountStepName2Text = FundHelper()
              .setPriceNumberFormatTwoDigit(price: investAmountStepValue2);
          investAmountStepName3Text = FundHelper()
              .setPriceNumberFormatTwoDigit(price: investAmountStepValue3);

          // if (investAmountStepIsDefault1) {
          //   selectedInvestAmountValue = investAmountStepValue1;
          // } else if (investAmountStepIsDefault2) {
          //   selectedInvestAmountValue = investAmountStepValue2;
          // } else if (investAmountStepIsDefault3) {
          //   selectedInvestAmountValue = investAmountStepValue3;
          // }

          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (investAmountStepName1 != "") ...[
                GestureDetector(
                  onTap: () {
                    double amount1 = investAmountStepValue1?.toDouble() ?? 0.0;
                    selectedInvestAmountValue = amount1;

                    investAmountSum = (amount1 + investAmountSum);

                    var newFormat = FundHelper()
                        .setPriceNumberFormatTwoDigit(price: investAmountSum);

                    log("investAmountSum newFormat: ${newFormat.toString()}");
                    var valuePrice = newFormat;

                    amountController.text = "$valuePrice";

                    amountValue = investAmountSum;

                    log("investAmountSum valuePrice: $valuePrice");
                    log("investAmountSum : $investAmountSum");
                    log("amountValue : $amountValue");
                    setState(() {});
                  },
                  child: Container(
                    width: FetchPixels.getPixelWidth(120),
                    height: FetchPixels.getPixelHeight(29),
                    decoration: BoxDecoration(
                      color: selectedInvestAmountValue == investAmountStepValue1
                          ? Repository.darkTapGreyBlueColor(context)
                          : Repository.darkBlackWhiteColor(context),
                      border: Border.all(
                          color:
                              Repository.darkPlatinumMerkleblueColor(context)),
                      borderRadius: BorderRadius.all(Radius.circular(7.0)),
                    ),
                    child: Center(
                      child: getCustomFont(
                          "$investAmountStepName1Text",
                          15,
                          selectedInvestAmountValue == investAmountStepValue1
                              ? Colors.white
                              : Repository.darkPlatinumMerkleblueColor(context),
                          2,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
              ],
              if (investAmountStepName2 != "") ...[
                GestureDetector(
                  onTap: () {
                    double amount2 = investAmountStepValue2?.toDouble() ?? 0.0;

                    selectedInvestAmountValue = amount2;
                    investAmountSum = (amount2 + investAmountSum);

                    var newFormat = FundHelper()
                        .setPriceNumberFormatTwoDigit(price: investAmountSum);

                    log("investAmountSum newFormat: ${newFormat.toString()}");
                    var valuePrice = newFormat;

                    amountController.text = "$valuePrice";

                    amountValue = investAmountSum;
                    log("investAmountSum valuePrice: $valuePrice");
                    log("investAmountSum : $investAmountSum");
                    log("amountValue : $amountValue");
                    setState(() {});
                  },
                  child: Container(
                    width: FetchPixels.getPixelWidth(120),
                    height: FetchPixels.getPixelHeight(29),
                    decoration: BoxDecoration(
                      color: selectedInvestAmountValue == investAmountStepValue2
                          ? Repository.darkTapGreyBlueColor(context)
                          : Repository.darkBlackWhiteColor(context),
                      border: Border.all(
                          color:
                              Repository.darkPlatinumMerkleblueColor(context)),
                      borderRadius: BorderRadius.all(Radius.circular(7.0)),
                    ),
                    child: Center(
                      child: getCustomFont(
                          "$investAmountStepName2Text",
                          15,
                          selectedInvestAmountValue == investAmountStepValue2
                              ? Colors.white
                              : Repository.darkPlatinumMerkleblueColor(context),
                          2,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
              ],
              if (investAmountStepName3 != "") ...[
                GestureDetector(
                  onTap: () {
                    double amount3 = investAmountStepValue3?.toDouble() ?? 0.0;

                    selectedInvestAmountValue = amount3;
                    investAmountSum = (amount3 + investAmountSum);
                    var newFormat = FundHelper()
                        .setPriceNumberFormatTwoDigit(price: investAmountSum);

                    log("investAmountSum newFormat: ${newFormat.toString()}");
                    var valuePrice = newFormat;

                    amountController.text = "$valuePrice";

                    amountValue = investAmountSum;
                    log("investAmountSum valuePrice: $valuePrice");
                    log("investAmountSum : $investAmountSum");
                    log("amountValue : $amountValue");
                    setState(() {});
                  },
                  child: Container(
                    width: FetchPixels.getPixelWidth(120),
                    height: FetchPixels.getPixelHeight(29),
                    decoration: BoxDecoration(
                      color: selectedInvestAmountValue == investAmountStepValue3
                          ? Repository.darkTapGreyBlueColor(context)
                          : Repository.darkBlackWhiteColor(context),
                      border: Border.all(
                          color:
                              Repository.darkPlatinumMerkleblueColor(context)),
                      borderRadius: BorderRadius.all(Radius.circular(7.0)),
                    ),
                    child: Center(
                      child: getCustomFont(
                          "$investAmountStepName3Text",
                          15,
                          selectedInvestAmountValue == investAmountStepValue3
                              ? Colors.white
                              : Repository.darkPlatinumMerkleblueColor(context),
                          2,
                          fontWeight: FontWeight.w400),
                    ),
                  ),
                ),
              ],
            ],
          );
        }

        return const SizedBox();
      },
    );
  }

  Widget buttonBuyQr({
    title = "",
    required selectedDefault,
    required List<ItemBuyQr> items,
    required Function onTap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: listButtonBuyQR.map((dataInList) {
        var nameButton = dataInList.namebutton;
        var value = dataInList.value;
        return GestureDetector(
          onTap: () => onTap(value),
          child: Container(
            width: FetchPixels.getPixelWidth(120),
            height: FetchPixels.getPixelHeight(29),
            decoration: BoxDecoration(
              color: selectedDefault == value ? merkleBlueColor : Colors.white,
              border: Border.all(color: merkleBlueColor),
              borderRadius: BorderRadius.all(Radius.circular(7.0)),
            ),
            child: Center(
              child: getCustomFont('$nameButton', 15,
                  selectedDefault == value ? Colors.white : merkleBlueColor, 2,
                  fontWeight: FontWeight.w400),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget currencyRow(String amountLabel, String currencyLabel) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              getCustomFont(amountLabel, 15,
                  Repository.darkPlatinumBlackColor(context), 2,
                  fontWeight: FontWeight.w400),
              // SizedBox(
              //   width: FetchPixels.getPixelWidth(273),
              //   child: getDefaultTextFiledWithLabel(
              //     alignmentGeometry: Alignment.topRight,
              //     context,
              //     '0',
              //     amountController,
              //     isEnable: false,
              //   ),
              // ),

              SizedBox(
                width: FetchPixels.getPixelWidth(273),
                height: FetchPixels.isMobile
                    ? FetchPixels.getPixelHeight(48)
                    : FetchPixels.getPixelHeight(55),
                child: TextFieldWidget(
                  keyText: amountFieldKey,
                  hintText: "0.00",
                  borderColor: borderColor,
                  controller: amountController,
                  focusNode: amountFocusNode,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [
                    ThousandSeparatorDecimalFormatter(),
                    // FilteringTextInputFormatter.digitsOnly,
                    FilteringTextInputFormatter.allow(
                        RegExp(r'^[0-9.,]+(\.[0-9.,]{0,4})?$')),
                  ],
                  onFocusChange: (hasFocus) {},
                  textAlignRight: true,
                  onChangedFunction: (value) async {
                    if (value == "") {
                      amountController.text = "";
                      amountValue = 0;
                      investAmountSum = 0;
                    }

                    if (value != "") {
                      investAmountSum = double.parse(value.replaceAll(',', ''));
                      amountValue = double.parse(value.replaceAll(',', ''));
                      log("onchange $amountValue");
                    } else {}

                    setState(() {});
                  },
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            getCustomFont(currencyLabel, 15,
                Repository.darkPlatinumBlackColor(context), 2,
                fontWeight: FontWeight.w400),
            SizedBox(
              width: FetchPixels.getPixelWidth(82),
              height: FetchPixels.isMobile
                  ? FetchPixels.getPixelHeight(48)
                  : FetchPixels.getPixelHeight(60),
              child: dropDown(
                  listData: currencyList,
                  selectedDefault: selectedCurrencyName),
            ),
          ],
        ),
      ],
    );
  }

  Widget cardDetailOrder(String mainTitle, String subTitle, String percentage,
      List<Widget> belowText,
      {bool isFavorite = false,
      bool isRecommend = false,
      bool isMyFundDetail = false,
      percentageColor = Colors.black}) {
    return Stack(
      children: [
        Column(
          children: [
            Container(
              padding:
                  EdgeInsets.only(bottom: FetchPixels.getPixelHeight(10.0)),
              width: FetchPixels.getPixelWidth(374),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        color: shadowColor,
                        blurRadius: 15,
                        offset: const Offset(0, 10))
                  ],
                  color: Repository.darkCardColor(context),
                  // border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.all(Radius.circular(10.0))),
              child: Column(
                children: [
                  getVerSpace(FetchPixels.getPixelHeight(20.0)),

                  //-----------------------------M-BLOCK------------------------
                  Container(
                    // padding: EdgeInsets.symmetric(vertical: 10.0),
                    margin: EdgeInsets.symmetric(horizontal: horspace),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            getVerSpace(FetchPixels.getPixelHeight(10.0)),
                            vm.isDark
                                ? getCustomFont(
                                    mainTitle,
                                    22,
                                    StylesDark.merkleBlueDark,
                                    2,
                                    fontWeight: FontWeight.bold,
                                  )
                                : getCustomLinearGradientFont(
                                    mainTitle,
                                    22,
                                    2,
                                    fontWeight: FontWeight.bold,
                                  ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  getPaddingWidget(
                    EdgeInsets.symmetric(horizontal: horspace),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        getCustomFont(subTitle, 18,
                            Repository.darkPlatinumTealColor(context), 2,
                            fontWeight: FontWeight.bold),
                        getCustomFont(percentage, 22, percentageColor, 2,
                            fontWeight: FontWeight.bold)
                      ],
                    ),
                  ),

                  //-----------------------------M-BLOCK------------------------

                  getVerSpace(FetchPixels.getPixelHeight(3.0)),

                  //-----------------------------FooterNav------------------------

                  getPaddingWidget(
                      EdgeInsets.symmetric(horizontal: horspace),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (percentage.isNotEmpty) ...[
                            vm.isDark
                                ? getCustomFont(
                                    '% NAV Change', 12, platinumColor, 2)
                                : getCustomLinearGradientFont(
                                    '% NAV Change', 12, 2),
                          ],
                        ],
                      )),
                  getVerSpace(FetchPixels.getPixelHeight(10.0)),
                  Column(
                    children: belowText,
                  ),

                  //-----------------------------FooterNav------------------------
                  getVerSpace(FetchPixels.getPixelHeight(10.0)),
                ],
              ),
            ),
          ],
        ),

        //---------------------Positionด้านบน---------------------
        Positioned(
          top: 0,
          right: 40.0,
          child: Row(
            children: [
              if (isRecommend) ...[
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: FetchPixels.getPixelWidth(5.0)),
                  decoration: BoxDecoration(
                      color: HexColor('#F0932B'),
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8.0),
                          bottomRight: Radius.circular(8.0))),
                  child: Row(
                    children: [
                      getSvgImage('merkle/bookmark.svg', width: 8, height: 8),
                      getHorSpace(FetchPixels.getPixelWidth(5.0)),
                      // แนะนำ
                      getCustomFont(context.t.recommend, 10, Colors.white, 2),
                    ],
                  ),
                ),
              ],
              getHorSpace(FetchPixels.getPixelHeight(4.0)),
              if (isMyFundDetail) ...[
                Container(
                  padding: EdgeInsets.symmetric(
                      horizontal: FetchPixels.getPixelWidth(5.0)),
                  decoration: BoxDecoration(
                      gradient: linearGradientBnt,
                      color: HexColor('#F0932B'),
                      borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(8.0),
                          bottomRight: Radius.circular(8.0))),
                  child: Row(
                    children: [
                      getSvgImage('merkle/bookmark.svg', width: 8, height: 8),
                      getHorSpace(FetchPixels.getPixelWidth(5.0)),
                      // มีกลยุทธ์นี้แล้ว
                      getCustomFont(
                          context.t.thereThisStrategy, 10, Colors.white, 2),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        // Positioned(
        //     top: 5,
        //     right: 10.0,
        //     child: isFavorite
        //         ? GestureDetector(
        //             onTap: () async {
        //               // * Load fund list
        //               // await FectHomeCubit().getFundRecomendList();
        //               // * Update fund favorite
        //               // bool resUpdated =
        //               //     await ApiSharedThreads().updateFundFavoriteThreads();
        //               // setState(() {
        //               //   isFavoriteFund = resUpdated;
        //               //   isFavorite = resUpdated;
        //               // });
        //             },
        //             child: getSvgImage(
        //               'merkle/star.svg',
        //             ),
        //           )
        //         : GestureDetector(
        //             onTap: () async {
        //               // * Load fund list
        //               // await FectHomeCubit().getFundRecomendList();
        //               // * Update fund favorite
        //               // bool resUpdated =
        //               //     await ApiSharedThreads().updateFundFavoriteThreads();
        //               // log("resUpdated : $resUpdated");
        //               // setState(() {
        //               //   isFavoriteFund = resUpdated;
        //               //   isFavorite = resUpdated;
        //               // });
        //             },
        //             child: getSvgImage(
        //               'merkle/star.svg',
        //               color: merkleGrey30Color,
        //             ),
        //           )),

        // Positioned(
        //   top: 0,
        //   right: 50.0,
        //   child: Container(
        //     padding: EdgeInsets.symmetric(
        //         horizontal: FetchPixels.getPixelWidth(5.0)),
        //     decoration: BoxDecoration(
        //         gradient: linearGradientBnt,
        //         color: HexColor('#F0932B'),
        //         borderRadius: BorderRadius.only(
        //             bottomLeft: Radius.circular(8.0),
        //             bottomRight: Radius.circular(8.0))),
        //     child: Row(
        //       children: [
        //         getSvgImage('merkle/bookmark.svg', width: 8, height: 8),
        //         getHorSpace(FetchPixels.getPixelWidth(5.0)),
        //         getCustomFont("มีกลยุทธ์นี้แล้ว", 10, Colors.white, 2),
        //       ],
        //     ),
        //   ),
        // ),
        // Positioned(
        //     bottom: 0,
        //     right: 0,
        //     child:
        //         getSvgImage('merkle/CoinGraphic.svg', width: 100, height: 120)),
        Positioned.fill(
          child: Align(
            alignment: Alignment.bottomRight,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(FetchPixels.getPixelHeight(10))),
              // borderRadius: BorderRadius.circular(
              //   FetchPixels.getPixelHeight(24),
              // ),
              child: getSvgImage(
                "merkle/circle_layout.svg",
                width: FetchPixels.getPixelHeight(100),
                height: FetchPixels.getPixelHeight(120),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget cardDetailOrderDefault({Widget widget = const SizedBox()}) {
    return Stack(
      children: [
        Column(
          children: [
            Container(
              padding:
                  EdgeInsets.only(bottom: FetchPixels.getPixelHeight(10.0)),
              width: FetchPixels.getPixelWidth(374),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        color: shadowColor,
                        blurRadius: 15,
                        offset: const Offset(0, 10))
                  ],
                  color: Colors.white,
                  // border: Border.all(color: Colors.black),
                  borderRadius: BorderRadius.all(Radius.circular(10.0))),
              child: widget,
            ),
          ],
        ),
        Positioned(
            bottom: 0,
            right: 0,
            child:
                getSvgImage('merkle/CoinGraphic.svg', width: 100, height: 120)),
      ],
    );
  }

  Widget textBelowCard(String labelLeft, String labelRight, String currency,
      Color titleColor, Color labelRightColor, Color currencyColor,
      {FontWeight? labelfontWeight,
      FontWeight? labelRightfontWeight,
      FontWeight? currencyfontWeight,
      String? image}) {
    return getPaddingWidget(
        EdgeInsets.symmetric(horizontal: horspace),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            getCustomFont(
              labelLeft,
              16,
              titleColor,
              2,
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                getCustomFont(labelRight, 16, labelRightColor, 2,
                    fontWeight: FontWeight.bold),
                getCustomFont(currency, 16, currencyColor, 2,
                    fontWeight: FontWeight.bold),
              ],
            ),
          ],
        ));
  }
}
