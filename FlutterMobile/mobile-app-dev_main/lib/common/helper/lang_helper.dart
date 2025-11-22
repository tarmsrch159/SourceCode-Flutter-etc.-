import 'package:flutter/material.dart';

import '../../gen/strings.g.dart';

List flagNameList = [
  {'name': 'English', 'name_local': 'English'},
  {'name': 'Thai', 'name_local': 'ไทย'},
  {'name': 'Vietnam', 'name_local': 'Tiếng Việt'},
  {'name': 'Lao', 'name_local': 'ພາສາລາວ'},
  {'name': 'Cambodia', 'name_local': 'ខ្មែរ'},
  {'name': 'Myanmar', 'name_local': 'ဗမာဘာသာစကား'},
];

void selectedLang(lang) {
  switch (lang.toString()) {
    case "en":
      print('AppLocale.en.languageCode : ${AppLocale.en.languageCode}');
      var nextLocale = AppLocale.en;
      LocaleSettings.setLocale(nextLocale);
      break; // The switch statement must be told to exit, or it will execute every case.
    case "th":
      print('AppLocale.th.languageCode : ${AppLocale.th.languageCode}');
      var nextLocale = AppLocale.th;
      LocaleSettings.setLocale(nextLocale);
      break;
    case "vn":
      print('AppLocale.vi.languageCode : ${AppLocale.vn.languageCode}');
      var nextLocale = AppLocale.vn;
      LocaleSettings.setLocale(nextLocale);
      break;
    case "lo":
      print('AppLocale.la.languageCode : ${AppLocale.vn.languageCode}');
      var nextLocale = AppLocale.lo;
      LocaleSettings.setLocale(nextLocale);
      break;
    case "cb":
      print('AppLocale.kh.languageCode : ${AppLocale.cb.languageCode}');
      var nextLocale = AppLocale.cb;
      LocaleSettings.setLocale(nextLocale);
      break;
    case "mm":
      print('AppLocale.kh.languageCode : ${AppLocale.cb.languageCode}');
      var nextLocale = AppLocale.mm;
      LocaleSettings.setLocale(nextLocale);
      break;
    default:
    // print('AppLocale.en.languageCode : ${AppLocale.en.languageCode}');
    // var nextLocale = AppLocale.en;
    // LocaleSettings.setLocale(nextLocale);
  }
}

Widget flagDisplayWidget(lang) {
  String name = "";
  String img_flag = "";

  switch (lang.toString()) {
    case "en":
      name = flagNameList[0]['name_local'];
      img_flag = "assets/images/flag/flag_en.png";
      break;
    case "th":
      name = flagNameList[1]['name_local'];
      img_flag = "assets/images/flag/flag_th.png";
      break;
    case "vn":
      name = flagNameList[2]['name_local'];
      img_flag = "assets/images/flag/flag_vi.png";
      break;
    case "lo":
      name = flagNameList[3]['name_local'];
      img_flag = "assets/images/flag/flag_la.png";
      break;
    case "cb":
      name = flagNameList[4]['name_local'];
      img_flag = "assets/images/flag/flag_kh.png";
      break;
    case "mm":
      name = flagNameList[5]['name_local'];
      img_flag = "assets/images/flag/flag_mm.png";
      break;
    default:
  }

  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Text(
        name,
        style: const TextStyle(
            color: Color(0xffF9781B),
            fontSize: 10.0,
            fontWeight: FontWeight.w400),
      ),
      SizedBox(width: 5.0),
      Image.asset(img_flag),
      Icon(Icons.keyboard_arrow_down),
    ],
  );
}

Widget flagImageWidget(lang) {
  String name = "";
  String img_flag = "";

  switch (lang.toString()) {
    case "en":
      name = flagNameList[0]['name_local'];
      img_flag = "assets/images/flag/flag_en.png";
      break;
    case "th":
      name = flagNameList[1]['name_local'];
      img_flag = "assets/images/flag/flag_th.png";
      break;
    case "vn":
      name = flagNameList[2]['name_local'];
      img_flag = "assets/images/flag/flag_vi.png";
      break;
    case "lo":
      name = flagNameList[3]['name_local'];
      img_flag = "assets/images/flag/flag_la.png";
      break;
    case "cb":
      name = flagNameList[4]['name_local'];
      img_flag = "assets/images/flag/flag_kh.png";
      break;
    case "mm":
      name = flagNameList[5]['name_local'];
      img_flag = "assets/images/flag/flag_mm.png";
      break;
    default:
  }

  return Image.asset(img_flag);
}

Widget flagImageDropdownWidget(lang) {
  String name_local = "";
  String img_flag = "";

  switch (lang.toString()) {
    case "en":
      name_local = flagNameList[0]['name_local'];
      img_flag = "assets/images/flag/flag_en.png";
      break;
    case "th":
      name_local = flagNameList[1]['name_local'];
      img_flag = "assets/images/flag/flag_th.png";
      break;
    case "vn":
      name_local = flagNameList[2]['name_local'];
      img_flag = "assets/images/flag/flag_vi.png";
      break;
    case "lo":
      name_local = flagNameList[3]['name_local'];
      img_flag = "assets/images/flag/flag_la.png";
      break;
    case "cb":
      name_local = flagNameList[4]['name_local'];
      img_flag = "assets/images/flag/flag_kh.png";
    case "mm":
      name_local = flagNameList[5]['name_local'];
      img_flag = "assets/images/flag/flag_mm.png";
      break;
    default:
  }

  // return Image.asset(img_flag);
  return Row(
    children: [
      flagImageWidget(lang),
      SizedBox(width: 5.0),
      Text(name_local),
    ],
  );
}

// Change image circle
Widget flagDisplayKYCWidget(lang) {
  String name = "";
  String img_flag = "";

  switch (lang.toString()) {
    case "en":
      name = flagNameList[0]['name_local'];
      img_flag = "assets/images/flag/flag_en.png";
      break;
    case "th":
      name = flagNameList[1]['name_local'];
      img_flag = "assets/images/flag/flag_th.png";
      break;
    case "vn":
      name = flagNameList[2]['name_local'];
      img_flag = "assets/images/flag/flag_vi.png";
      break;
    case "lo":
      name = flagNameList[3]['name_local'];
      img_flag = "assets/images/flag/flag_la.png";
      break;
    case "cb":
      name = flagNameList[4]['name_local'];
      img_flag = "assets/images/flag/flag_kh.png";
      break;
    case "mm":
      name = flagNameList[5]['name_local'];
      img_flag = "assets/images/flag/flag_mm.png";
      break;
    default:
  }

  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Image.asset(img_flag),
      Flexible(child: Icon(Icons.keyboard_arrow_down)),
    ],
  );
}
