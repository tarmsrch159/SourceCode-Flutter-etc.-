import 'package:donut_chart_1/card/card_chart.dart';
import 'package:donut_chart_1/chart/pie_chart.dart';
import 'package:flutter/material.dart';
import 'package:pie_chart/pie_chart.dart';

class donutChart extends StatefulWidget {
  const donutChart({super.key});

  @override
  State<donutChart> createState() => _donutChartState();
}

class _donutChartState extends State<donutChart> {
  Widget roundedText({String label = ""}) {
    return Container(
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        child: Container(
          width: 70,
          height: 20,
          decoration: BoxDecoration(
            color: Colors.grey[800],
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
              child: Text(
            label,
            style: TextStyle(
                fontWeight: FontWeight.bold, color: Colors.greenAccent[700]),
          )),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Stack(children: [
        cardChart(),
        pie_chart(),
        Positioned(
            top: 290,
            left: 95,
            child: Container(
                child: Column(
              children: [
                Text('มูลค่ารวม',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white, fontSize: 14.0)),
                Text(
                  '500,000',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white, fontSize: 18.0),
                ),
                SizedBox(height: 5.0,),
                roundedText(label: '+150%'),
                SizedBox(height: 5.0,),
                Text('มูลค่าต้นทุน',
                    style: TextStyle(
                        fontWeight: FontWeight.bold, color: Colors.white)),
                Text(
                  '200,000',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ],
            )))
      ]),
    );
  }
}
