import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hi_tech_app/common/constants/colors.dart';
import 'package:hi_tech_app/cubit/pms/pms_cubit.dart';
import 'package:hi_tech_app/screen/widget/tools/loading_widget.dart';

import '../../gen/strings.g.dart';
import '../../models/pms_model.dart';
import '../../services/tools/fetch_api_cubit.dart';
import '../widget/iconButtonBack.dart';

class PmsScreen extends StatefulWidget {
  const PmsScreen({super.key});

  @override
  State<PmsScreen> createState() => _PmsScreenState();
}

class _PmsScreenState extends State<PmsScreen> {
  String showYear = '';
  String showYearTo = '';

  DateTime _initialDate = DateTime(DateTime.now().year);
  DateTime _initialDateTo = DateTime.now();
  DateTime _selectedYear = DateTime(DateTime.now().year - 1);
  DateTime _selectedYearTo = DateTime.now();

  int startYear = 0;
  int endYear = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {
      showYearTo = DateTime.now().year.toString();
      showYear = "${(DateTime.now().year.toInt() - 1)}";

      startYear = (DateTime.now().year.toInt() - 1);
      endYear = DateTime.now().year;
    });

    // fetch api cubit
    fetchPmsApiCubit(startYear: startYear, endYear: endYear);
  }

  selectYear(context, isFirst) async {
    // Show dialog
    showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Select Year'),
              ],
            ),
            content: SizedBox(
              width: 300,
              height: 300,
              child: Theme(
                data: ThemeData.light().copyWith(
                  colorScheme: ColorScheme.light(
                    primary:
                        mainColor, // This changes the color of the year picker
                  ),
                ),
                child: YearPicker(
                  initialDate: isFirst ? _initialDate : _initialDateTo,
                  firstDate: isFirst
                      ? DateTime(DateTime.now().year - 10, 1)
                      : _selectedYear,
                  lastDate: isFirst ? _initialDate : _initialDateTo,
                  // save the selected date to _selectedDate DateTime variable.
                  // It's used to set the previous selected date when
                  // re-showing the dialog.
                  selectedDate: isFirst ? _selectedYear : _selectedYearTo,
                  onChanged: (DateTime dateTime) {
                    // close the dialog when year is selected.
                    print(
                        "YearPicker selected : ${dateTime.millisecondsSinceEpoch}");
                    print(
                        "YearPicker DateTime.now(): ${DateTime.now().millisecondsSinceEpoch}");

                    setState(() {
                      if (isFirst) {
                        showYear = dateTime.year.toString();
                        _selectedYear = dateTime;
                      } else {
                        showYearTo = dateTime.year.toString();
                        _selectedYearTo = dateTime;
                        // อัพเดตปีให้น้อยกว่าที่เลือก
                        _initialDate = dateTime;
                        // if (dateTime.millisecondsSinceEpoch <
                        //     DateTime.now().millisecondsSinceEpoch) {
                        //   _selectedYearTo = DateTime.now();
                        // } else {
                        //   _selectedYearTo = dateTime;
                        // }
                      }
                    });

                    // fetch api cubit
                    fetchPmsApiCubit(
                        startYear: _selectedYear.year,
                        endYear: _selectedYearTo.year);
                    Navigator.pop(context);

                    // Do something with the dateTime selected.
                    // Remember that you need to use dateTime.year to get the year
                  },
                ),
              ),
            ),
          );
        });
  }

  Widget itemPms(List<ItemItem> items) {
    print("itemPms items : $items");
    // ItemItem itemPms = items;

    return Container(
      // margin: EdgeInsets.only(top: 5.0),
      padding: EdgeInsets.all(8.0),
      child: Column(
        children: List.generate(items.length, (index) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                items[index].formName.toString(),
                style: const TextStyle(fontSize: 12.0),
              ),
              Row(
                children: [
                  Text(
                    "${items[index].actual}/${items[index].total}",
                    style: const TextStyle(fontSize: 12.0, color: mainColor),
                  ),
                  const SizedBox(
                    width: 5.0,
                  ),
                  const Text(
                    '%',
                    style: TextStyle(fontSize: 12.0, color: Color(0xffA6A6A6)),
                  ),
                ],
              )
            ],
          );
        }),
      ),
    );
  }

  Widget _cardPmsWidget(PmsModelItem item) {
    String year = item.year.toString();
    List<ItemItem> items = item.items;
    return Container(
      margin: EdgeInsets.only(top: 10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(year),
          itemPms(items),
          // Text(year),
          // itemPms(items),
          // Text(year),
          // itemPms(items),
          // Text(year),
          // itemPms(items),
          // Text(year),
          // itemPms(items),
        ],
      ),
    );
  }

  Widget _boxCalendarWidget(text, context, isFirst) {
    return InkWell(
      onTap: () {
        selectYear(context, isFirst);
      },
      child: Container(
        width: 120.0,
        padding: EdgeInsets.all(10.0),
        decoration: BoxDecoration(
          border: Border.all(color: mainColor),
          borderRadius: BorderRadius.all(Radius.circular(10.0)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(text),
            Icon(FontAwesomeIcons.calendar, color: mainColor)
          ],
        ),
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
          context.t.pms,
          style: TextStyle(fontSize: 16.0),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0.0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // Year
                _boxCalendarWidget(showYear, context, true),
                SizedBox(width: 5.0),
                Text("-", style: TextStyle(color: mainColor)),
                SizedBox(width: 5.0),
                // Year to
                _boxCalendarWidget(showYearTo, context, false),
              ],
            ),
            SizedBox(
              height: 20.0,
            ),
            Flexible(
              child: Container(
                padding: EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  border: Border.all(color: Color(0xffDCE6F7)),
                  borderRadius: BorderRadius.all(Radius.circular(10.0)),
                ),
                child: BlocBuilder<PmsCubit, PmsState>(
                  builder: (context, state) {
                    print("Pms state : ${state}");
                    if (state is PmsLoading) {
                      return Container(
                          width: double.infinity,
                          height: 300,
                          child: loadingIndicator());
                    }
                    if (state is PmsLoaded) {
                      List<PmsModelItem> items = state.items;
                      return items.length > 0
                          ? SingleChildScrollView(
                              child: Column(
                                children: [
                                  for (PmsModelItem item in items)
                                    _cardPmsWidget(item)
                                  // _cardPmsWidget(),
                                  // _cardPmsWidget(),
                                ],
                              ),
                            )
                          : Container(
                              width: double.infinity,
                              height: 300,
                              child:
                                  Center(child: Text(context.t.dataNotFound)),
                            );
                    }
                    return Container(
                      width: double.infinity,
                      height: 300,
                      child: Center(child: Text(context.t.dataNotFound)),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
