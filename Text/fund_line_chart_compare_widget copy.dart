// import 'package:fl_chart_app/presentation/resources/app_resources.dart';
import 'dart:convert';
import 'dart:developer';

import 'package:Merkle/app/models/merkle/fund/model_fund_compare.dart';
import 'package:Merkle/app/view/chart/data/spotsGraph.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

import '../../../../base/constant.dart';
import '../../../../base/helper/fund_helper.dart';
import '../../../../base/resizer/fetch_pixels.dart';
import '../../../models/merkle/model_map_xy.dart';
import '../../home/detail_screen.dart';

// class LineChartWidget extends StatelessWidget {
//   final bool isShowingMainData;
//   final LineChartData lineChartSpotsData;

//   const LineChartWidget({
//     required this.isShowingMainData,
//     required this.lineChartSpotsData,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return LineChart(
//       lineChartSpotsData,
//       duration: const Duration(milliseconds: 250),
//     );
//   }
// }

class FundLineChartCompareWidget extends StatefulWidget {
  final List<TradingChart> tradingCharts;
  final String periodText;
  const FundLineChartCompareWidget({
    super.key,
    required this.tradingCharts,
    this.periodText = "",
  });

  @override
  State<StatefulWidget> createState() => FundLineChartCompareWidgetState();
}

class FundLineChartCompareWidgetState
    extends State<FundLineChartCompareWidget> {
  late bool isShowingMainData;
  List<TradingChart> tradingCharts = [];
  double minX = 0;
  double maxX = 0;
  double minY = 0;
  double maxY = 0;
  LineChartData lineChartSpotsData = LineChartData();
  List<LineChartBarData> lineChartBarDataList = [];
  List<LineChartBarData> lineBarsData = [];
  String periodText = "";
  var tooltipsOnBar_1;
  var tooltipsOnBar_2;
  List<int> showingTooltipOnSpots = [];
  String _heldPrice = "";
  String? spotsDate;
  List<LineBarSpot> showingSpots = [];
  LineTouchData lineTouchData = LineTouchData();
  @override
  void initState() {
    super.initState();
    isShowingMainData = true;
    tradingCharts = widget.tradingCharts;
    periodText = widget.periodText;

    setState(() {});

    print(
        "FundLineChartCompareWidgetState compare : ${TradingChart().copyWith()}");
    print("FundLineChartCompareWidgetState periodText : ${periodText}");
    List data = [];
    List dataName = [];
    for (TradingChart element in tradingCharts) {
      List<Datum>? valuationChartsData = element.data;
      if (valuationChartsData != null && valuationChartsData.isNotEmpty) {
        for (Datum item in valuationChartsData) {
          data.add(item.value!.toDouble());
        }
        dataName.add(valuationChartsData.length);
      } else {
        data.add(0.0); // or some other default value
        dataName.add(0); // or some other default value
      }
    }

    int maxDataName =
        dataName.reduce((current, next) => current > next ? current : next);
    ModelMapXy item = FundHelper().mapXyCal(data: data);
    //สูตรหารค่า Y
    double calMaxY = 1.0;
    if (item.maxY! > 1000000) {
      calMaxY = 1000000;
    } else {
      calMaxY = 1000;
    }
    minX = item.minX!;
    maxX = maxDataName.toDouble();
    minY = item.minY! / 1000 * 0.1;
    maxY = item.maxY! / calMaxY * 0.1;

    List<Datum>? valuationChartsData = [];
    for (TradingChart element in tradingCharts) {
      valuationChartsData = element.data ?? [];
      FundStyle? fundStyle = element.fundStyle;

      String colorFundStyle = fundStyle!.rgbCodeColor ?? "#54C8E0";
      // print(
      //     "FundLineChartCompareWidgetState colorFundStyle : ${colorFundStyle}");
      // log('valuationChartsData Check Data : ${jsonEncode(valuationChartsData)}');
      int i = 0;
      List<FlSpot> spotsData = [];
      for (Datum data in valuationChartsData) {
        spotsData.add(
            FlSpot(i.toDouble(), (data.value!.toDouble() / calMaxY * 0.1)));
        i++;
      }

      for (Datum item in valuationChartsData) {
        data.add(item.value!.toDouble());
      }

      lineChartBarDataList.add(lineChartBarData(
        color: colorFundStyle,
        spots: spotsData,
      ));
    }
    lineBarsData = lineChartBarDataList;
    tooltipsOnBar_1 = lineBarsData[0];
    tooltipsOnBar_2 = lineBarsData[1];

    lineTouchData = LineTouchData(
      enabled: true,
      handleBuiltInTouches: false,
      mouseCursorResolver: (FlTouchEvent event, LineTouchResponse? response) {
        if (response == null || response.lineBarSpots == null) {
          return SystemMouseCursors.basic;
        }
        return SystemMouseCursors.click;
      },
      touchCallback: (FlTouchEvent event, LineTouchResponse? response) {
        log("response. : ${response?.lineBarSpots!.length}");
        showingTooltipOnSpots = [];
        if (response == null || response.lineBarSpots == null) {
          return log('touchCallback called null');
        }

        if (event is FlTapUpEvent) {
          // final spotIndex = response.lineBarSpots!.first.spotIndex;
          // final flSpot = response.lineBarSpots!.first;
          // double spotK = 0;
          // double spotM = 0;
          // spotsDate = valuationChartsData![flSpot.x.toInt()].label ?? '';
          // setState(() {
          //   // log('showingTooltipOnSpots : $showingTooltipOnSpots');
          //   if (showingTooltipOnSpots.contains(spotIndex)) {
          //     showingTooltipOnSpots.remove(spotIndex);
          //   } else {
          //     showingTooltipOnSpots.add(spotIndex);
          //   }

          //   // for (TouchLineBarSpot element in response.lineBarSpots ?? []) {
          //   //   // log('showingTooltipOnSpots element : ${element.}');
          //   // }
          //   // log('showingTooltipOnSpots flSpot.y 1 : ${response.lineBarSpots![1].y}');
          //   // log('showingTooltipOnSpots flSpot.y 2 : ${response.lineBarSpots![1].y}');

          //   if (flSpot.y < 1000000) {
          //     // spotK = flSpot.y / 1000;
          //     spotK = flSpot.y;
          //     setState(() {
          //       _heldPrice = 'Price : ${spotK.toStringAsFixed(4)} K';
          //     });
          //   } else {
          //     // spotM = flSpot.y / 1000000;
          //     spotM = flSpot.y;
          //     setState(() {
          //       _heldPrice = 'Price : ${spotM.toStringAsFixed(4)} M';
          //     });
          //   }
          // });
          // final spotIndex = response.lineBarSpots!.first.spotIndex;
          _heldPrice = "";
          int i = 1;
          log("response.lineBarSpots : ${response.lineBarSpots}");
          for (TouchLineBarSpot itemBarSpot in response.lineBarSpots ?? []) {
            // if (showingTooltipOnSpots.contains(itemBarSpot.spotIndex)) {
            //   showingTooltipOnSpots.remove(itemBarSpot.spotIndex);
            // } else {
            //   showingTooltipOnSpots.add(itemBarSpot.spotIndex);
            // }

            log("maxX i $i : ${maxX}");
            log("valuationChartsData i $i : ${itemBarSpot.x}");
            log("itemBarSpot.x.toInt() i $i : ${itemBarSpot.x}");
            log("itemBarSpot.y.toInt() i $i : ${itemBarSpot.y}");
            if (itemBarSpot.x.toInt() > 0) {
              if (valuationChartsData!
                  .asMap()
                  .containsKey(itemBarSpot.x.toInt())) {
                print('Exists i $i ');

                spotsDate =
                    valuationChartsData[itemBarSpot.x.toInt()].label ?? '';
                showingTooltipOnSpots.add(itemBarSpot.spotIndex);

                if (itemBarSpot.y < 1000000) {
                  // spotK = flSpot.y / 1000;
                  // spotK = itemBarSpot.y;
                  setState(() {
                    _heldPrice +=
                        'Fund $i : ${itemBarSpot.y.toStringAsFixed(4)} K \n';
                  });
                } else {
                  // spotM = flSpot.y / 1000000;
                  // spotM = flSpot.y;
                  setState(() {
                    _heldPrice +=
                        'Fund $i : ${itemBarSpot.y.toStringAsFixed(4)} M \n';
                  });
                }
              } else {
                print('Doesn\'t exist i $i');
                log('Doesn\'t exist i response ${response.lineBarSpots}');
                log('Doesn\'t exist i valuationChartsData ${valuationChartsData.length}');
                final lineBarFirst = response.lineBarSpots!.first;
                final spotIndex = lineBarFirst.spotIndex;
                spotsDate = valuationChartsData[5].label ?? '';
                showingTooltipOnSpots.add(spotIndex - 1);

                if (lineBarFirst.y < 1000000) {
                  // spotK = flSpot.y / 1000;
                  // spotK = itemBarSpot.y;
                  setState(() {
                    _heldPrice +=
                        'Fund $i : ${lineBarFirst.y.toStringAsFixed(4)} K \n';
                  });
                } else {
                  // spotM = flSpot.y / 1000000;
                  // spotM = flSpot.y;
                  setState(() {
                    _heldPrice +=
                        'Fund $i : ${lineBarFirst.y.toStringAsFixed(4)} M \n';
                  });
                }
                setState(() {});
              }
            }

            i++;
          }

          // final spotIndex = response.lineBarSpots!.first.spotIndex;
          // final flSpot = response.lineBarSpots!.first;
          // double spotK = 0;
          // double spotM = 0;
          // spotsDate = valuationChartsData![flSpot.x.toInt()].label ?? '';
          // setState(() {
          //   // log('showingTooltipOnSpots : $showingTooltipOnSpots');
          //   if (showingTooltipOnSpots.contains(spotIndex)) {
          //     showingTooltipOnSpots.remove(spotIndex);
          //   } else {
          //     showingTooltipOnSpots.add(spotIndex);
          //   }

          //   if (flSpot.y < 1000000) {
          //     // spotK = flSpot.y / 1000;
          //     spotK = flSpot.y;
          //     setState(() {
          //       _heldPrice = 'Price : ${spotK.toStringAsFixed(4)} K';
          //     });
          //   } else {
          //     // spotM = flSpot.y / 1000000;
          //     spotM = flSpot.y;
          //     setState(() {
          //       _heldPrice = 'Price : ${spotM.toStringAsFixed(4)} M';
          //     });
          //   }
          // });
        }
      },
      touchTooltipData: LineTouchTooltipData(
          fitInsideHorizontally: true,
          fitInsideVertically: true,
          getTooltipItems: (List<LineBarSpot> lineBarsSpot) {
            return lineBarsSpot.map((lineBarSpot) {
              return LineTooltipItem(
                '$_heldPrice \n',
                // textAlign: TextAlign.end,
                // textDirection: TextDirection.rtl,
                const TextStyle(
                  fontSize: 10,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontFamily: Constant.fontsFamily,
                ),
                children: [
                  TextSpan(
                    text: 'Date : $spotsDate',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.normal,
                      fontFamily: Constant.fontsFamily,
                    ),
                  ),
                ],
              );
            }).toList();
          }),
    );

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.2,
      child: Padding(
        padding:
            EdgeInsets.symmetric(horizontal: FetchPixels.getPixelWidth(0.0)),
        child: Stack(
          children: <Widget>[
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                // Text("$periodText"),
                Expanded(
                  child: LineChart(
                    LineChartData(
                      showingTooltipIndicators:
                          showingTooltipOnSpots.map((index) {
                        List<LineBarSpot> spots = [];

                        // if (tooltipsOnBar_1.spots.length > index) {
                        //   spots.add(LineBarSpot(
                        //     tooltipsOnBar_1,
                        //     lineBarsData.indexOf(tooltipsOnBar_1),
                        //     tooltipsOnBar_1.spots[index],
                        //   ));
                        // } else {
                        //   spots.add(LineBarSpot(
                        //     tooltipsOnBar_2,
                        //     lineBarsData.indexOf(tooltipsOnBar_2),
                        //     tooltipsOnBar_2.spots[index],
                        //   ));
                        // }
                        // ;

                        if (tooltipsOnBar_2.spots.length > index) {
                          spots.add(LineBarSpot(
                            LineChartBarData(
                              spots: [FlSpot(0, 10)],
                              color: Colors.red,
                              barWidth: 2,
                            ),
                            lineBarsData.indexOf(tooltipsOnBar_2),
                            FlSpot(0, 10),
                          ));
                        }

                        return ShowingTooltipIndicators(spots);
                      }).toList(),
                      lineTouchData: lineTouchData,
                      gridData: gridData,
                      titlesData: titlesData,
                      borderData: borderData,
                      lineBarsData: lineBarsData,
                      minX: 0,
                      maxX: maxX,
                      minY: minY,
                      maxY: maxY,
                    ),
                    duration: const Duration(milliseconds: 250),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // LineTouchData lineTouchData = const LineTouchData(
  //   handleBuiltInTouches: true,
  //   touchTooltipData: LineTouchTooltipData(
  //       // getTooltipColor: (touchedSpot) => Colors.blueGrey.withOpacity(0.8),
  //       ),
  // );

  Widget leftTitleWidgets(double value, TitleMeta meta) {
    dynamic style = TextStyle(
        // fontWeight: FontWeight.bold,
        fontSize: 14,
        color: HexColor('#687385'));
    String text;
    switch (value.toInt()) {
      case 0:
        text = '0';
        break;
      case 1:
        text = '1';
        break;
      case 2:
        text = '2';
        break;
      case 3:
        text = '4';
        break;
      case 4:
        text = '5';
        break;

      default:
        return Container();
    }

    return Text(text, style: style, textAlign: TextAlign.center);
  }

  FlTitlesData titlesData = FlTitlesData(
    bottomTitles: AxisTitles(
      sideTitles: bottomTitles,
    ),
    rightTitles: const AxisTitles(
      sideTitles: SideTitles(showTitles: false),
    ),
    topTitles: const AxisTitles(
      sideTitles: SideTitles(showTitles: false),
    ),
    leftTitles: AxisTitles(
      sideTitles: leftTitles(),
    ),
  );

  LineChartBarData lineChartBarData(
      {String color = "#54C8E0", List<FlSpot> spots = const []}) {
    return LineChartBarData(
      isCurved: false,
      // color: AppColors.contentColorYellow,
      gradient: LinearGradient(colors: [
        HexColor(color),
        HexColor(color),
      ]),
      barWidth: 2,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(
          show: true,
          gradient: LinearGradient(colors: [
            HexColor(color).withOpacity(0.7), // 50% opacity
            HexColor(color).withOpacity(0), // 50% opacity
          ])
          // color: AppColors.contentColorYellow.withOpacity(0),
          ),
      spots: spots,
    );
  }
}

Widget leftTitleWidgets(double value, TitleMeta meta) {
  dynamic style = TextStyle(
      // fontWeight: FontWeight.bold,
      fontSize: 14,
      color: HexColor('#687385'));
  String text;
  switch (value.toInt()) {
    case 0:
      text = '';
      break;
    case 1:
      text = '';
      break;
    case 2:
      text = '';
      break;
    case 3:
      text = '';
      break;
    case 4:
      text = '';
      break;

    default:
      return Container();
  }

  return Text(text, style: style, textAlign: TextAlign.center);
}

SideTitles leftTitles() => const SideTitles(
      getTitlesWidget: leftTitleWidgets,
      showTitles: false,
      interval: 1,
      reservedSize: 40,
    );

Widget bottomTitleWidgets(double value, TitleMeta meta) {
  const style =
      TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white);
  Widget text;
  switch (value.toInt()) {
    case 2:
      text = const Text('SEPT', style: style);
      break;
    case 7:
      text = const Text('OCT', style: style);
      break;
    case 12:
      text = const Text('DEC', style: style);
      break;
    default:
      text = const Text('');
      break;
  }

  return SideTitleWidget(
    axisSide: meta.axisSide,
    space: 10,
    child: text,
  );
}

SideTitles get bottomTitles => const SideTitles(
      showTitles: false,
      reservedSize: 32,
      interval: 1,
      getTitlesWidget: bottomTitleWidgets,
    );

FlGridData get gridData => FlGridData(
      show: true,
      drawHorizontalLine: true,
      drawVerticalLine: false,
      horizontalInterval: 1,
      getDrawingHorizontalLine: (value) {
        return FlLine(
          color: HexColor('#C0C8D2').withOpacity(0.3),
          strokeWidth: 1,
        );
      },
    );

FlBorderData get borderData => FlBorderData(
      show: true,
      border: Border(
        bottom: BorderSide(
            color: AppColors.mainTextColor3.withOpacity(0.2), width: 1),
        left: const BorderSide(color: Colors.transparent),
        right: const BorderSide(color: Colors.transparent),
        top: BorderSide(
            color: AppColors.mainTextColor3.withOpacity(0.2), width: 1),
      ),
    );

LineChartBarData get lineChartBarData1_1 => LineChartBarData(
      isCurved: true,
      gradient: LinearGradient(colors: [
        HexColor('#09AF9F'), // 50% opacity
        HexColor('#09AF9F'), // 50% opacity
      ]),
      barWidth: 2,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(
          show: true,
          gradient: LinearGradient(colors: [
            HexColor('#09AF9F').withOpacity(0.7), // 50% opacity
            HexColor('#09AF9F').withOpacity(0), // 50% opacity
          ])
          // color: AppColors.contentColorYellow.withOpacity(0),
          ),
      spots: spotsData2,
    );

LineChartBarData get lineChartBarData1_2 => LineChartBarData(
      isCurved: true,
      // color: AppColors.contentColorYellow,
      gradient: LinearGradient(colors: [
        HexColor('#54C8E0'),
        HexColor('#54C8E0'),
      ]),
      barWidth: 2,
      isStrokeCapRound: true,
      dotData: const FlDotData(show: false),
      belowBarData: BarAreaData(
          show: true,
          gradient: LinearGradient(colors: [
            HexColor('#54C8E0').withOpacity(0.7), // 50% opacity
            HexColor('#54C8E0').withOpacity(0), // 50% opacity
          ])
          // color: AppColors.contentColorYellow.withOpacity(0),
          ),
      spots: spotsData1,
    );
