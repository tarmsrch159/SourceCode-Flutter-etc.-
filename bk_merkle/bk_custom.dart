import 'dart:developer';
import 'dart:ui';

import 'package:Merkle/app/view/dialog/bottom_sheet/custom_widget_bottom_sheet.dart';
import 'package:Merkle/base/color_data.dart';
import 'package:Merkle/repo/repository.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../base/app/view/base_screen.dart';
import '../../../../../base/constant.dart';
import '../../../../../base/linear_gradient_data.dart';
import '../../../../../base/resizer/fetch_pixels.dart';
import '../../../../../base/widget_utils.dart';
import '../../../../../gen/strings.g.dart';
import '../../../../routes/app_routes.dart';
import '../../../appbar/appbar_widget.dart';

class CustomizeScreen extends StatefulWidget {
  const CustomizeScreen({super.key});

  @override
  State<CustomizeScreen> createState() => _CustomizeScreenState();
}

class _CustomizeScreenState extends State<CustomizeScreen> {
  void backToPrev() {
    Constant.backToPrev(context);
  }

  List<String> _itSkills = [
    'ราคาเหรียญ',
    'บทความ Merkle',
    'กลยุทธ์ของเรา',
    'เมนูลัด',
    'บทความ Crypto Mind'
  ];
  List<String> _keys = [];

  @override
  void initState() {
    super.initState();
    _keys = _itSkills.map((e) => e).toList();
  }

  // final List<int> _items = List<int>.generate(10, (int index) => index);

  List<dataMockup> _items = [
    dataMockup(title: 'ราคาเหรียญ', key: '0', id: 0),
    dataMockup(title: 'บทความ Merkle', key: '1', id: 1),
    dataMockup(title: 'กลยุทธ์ของเรา', key: '2', id: 2),
    dataMockup(title: 'เมนูลัด', key: '3', id: 3),
    dataMockup(title: 'บทความ Crypto Mind', key: '4', id: 4),
    dataMockup(title: 'ปรับแต่งหน้าแรก', key: '5', id: 5),
  ];

  Future<void> saveOrders(List<String> keys) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setStringList('order_key', keys);
  }

  void onReorder(int oldIndex, int newIndex) {
    if (newIndex > oldIndex) newIndex--;
    final String item = _keys.removeAt(oldIndex);
    _keys.insert(newIndex, item);
    _itSkills = _keys.toList();
    saveOrders(_keys);
    print('item data: $item');
    setState(() {});
  }

  var horspace = FetchPixels.getPixelHeight(20);
  @override
  Widget build(BuildContext context) {
    //** Card **//
    final List<Widget> cards = <Widget>[
      for (dataMockup item in _items)
        ReorderableDragStartListener(
          key: UniqueKey(),
          index: item.id,
          child: Container(
            margin:
                EdgeInsets.symmetric(vertical: FetchPixels.getPixelHeight(8)),
            height: FetchPixels.getPixelHeight(77),
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(FetchPixels.getPixelHeight(16)),
              color: Repository.cardHomeScreenColor(context),
              boxShadow: [
                BoxShadow(
                  color: shadowColor,
                  blurRadius: 23,
                )
              ],
            ),
            child: getPaddingWidget(
                EdgeInsets.symmetric(horizontal: horspace),
                Row(
                  children: [
                    getCustomFont('${item.title}', 18, merkleTealColor, 2,
                        fontWeight: FontWeight.w700),
                    Spacer(),
                    getSvgImage(Repository.darkHamburgerColor(context)),
                  ],
                )),
          ),
        ),
    ];

    //** decoration Card */
    Widget proxyDecorator(
        Widget child, int index, Animation<double> animation) {
      final ReorderableDragStartListener reorderableDragStartListener =
          cards[index] as ReorderableDragStartListener;
      final Container container =
          reorderableDragStartListener.child as Container;
      final Decoration? decoration = container.decoration;
      final EdgeInsetsGeometry? margin = container.margin;
      final BoxConstraints? constraints = container.constraints;
      final Widget? child = container.child;
      final BoxDecoration boxDecoration =
          decoration != null ? decoration as BoxDecoration : BoxDecoration();
      final double animValue = Curves.easeInOut.transform(animation.value);
      final double elevation = lerpDouble(1, 6, animValue)!;
      final double scale = lerpDouble(1, 1.02, animValue)!;
      return AnimatedBuilder(
        animation: animation,
        builder: (BuildContext context, Widget? child) {
          return Transform.scale(
            scale: scale,
            // Create a Card based on the color and the content of the dragged one
            // and set its elevation to the animated value.
            child: Card(
              elevation: elevation,
              margin: margin,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 374,
                height: 71,
                decoration: boxDecoration,
                child: child,
              ),
            ),
          );
        },
        child: child,
      );
    }

    return BaseScreen(
      resizeToAvoidBottomInset: false,
      appBar: appbarWidget(
        title: getCustomFont('จัดการ Widget ในหน้าแรก', 22, Colors.white, 1,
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
        decoration: BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
          color: Repository.primaryScreenColor(context),
        ),
        child: getPaddingWidget(
            EdgeInsets.symmetric(horizontal: horspace),
            Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(
                      vertical: FetchPixels.getPixelHeight(16)),
                  height: FetchPixels.getPixelHeight(77),
                  decoration: BoxDecoration(
                    borderRadius:
                        BorderRadius.circular(FetchPixels.getPixelHeight(16)),
                    color: Repository.cardHomeScreenColor(context),
                    boxShadow: [
                      BoxShadow(
                        color: shadowColor,
                        blurRadius: 23,
                      )
                    ],
                  ),
                  child: getPaddingWidget(
                      EdgeInsets.symmetric(horizontal: 32),
                      Row(
                        children: [
                          getCustomFont('เรื่องสำคัญวันนี้', 18, grey40, 2,
                              fontWeight: FontWeight.w700),
                          Spacer(),
                        ],
                      )),
                ),
                Expanded(
                  child: ReorderableListView(
                    proxyDecorator: proxyDecorator,
                    children: cards,
                    onReorder: (int oldIndex, int newIndex) {
                      log('New Index : $newIndex');
                      log('Old Index : $oldIndex');
                      setState(() {
                        if (oldIndex < newIndex) {
                          newIndex -= 1;
                        }
                        dataMockup item = _items.removeAt(oldIndex);
                        _items.insert(newIndex, item);
                        log('dataMockup item : $_items');
                        log('Items map : ${_items.map((e) => e.key).toList()}');
                      });
                    },
                  ),
                ),
                getLinearGradientButton(
                  context,
                  'บันทึก',
                  Colors.white,
                  () {
                    custom_widget_BottomSheet()
                        .custom_widgetBottomSheet(context, () {
                      Constant.sendToNext(context, Routes.homeScreenRoute,
                          arguments: {
                            'key': _items.map((e) => e.key).toList()
                          });
                    });
                  },
                  16,
                  weight: FontWeight.w600,
                  borderRadius:
                      BorderRadius.circular(FetchPixels.getPixelHeight(15)),
                  buttonHeight: FetchPixels.getPixelHeight(60),
                  isLinearGradient: true,
                  linearGradient: linearGradientBnt,
                ),
                getVerSpace(FetchPixels.getPixelHeight(39)),
              ],
            )),
      ),
    );
  }
}

class dataMockup {
  final String title;
  final String key;
  final int id;

  dataMockup({required this.title, required this.key, required this.id});
}
