import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';
import 'package:provider/provider.dart';

import '../app/view_models/view_models.dart';
import '../base/color_data.dart';
import '../base/linear_gradient_data.dart';

class Repository {
  static Color bgColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.primaryColor : StylesDark.whiteColor;
  }

  static Color cardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.accentColor : StylesDark.whiteColor;
  }

  static Color cardColor2(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.accentColor : StylesDark.greenColor;
  }

  static Color navbarColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.backColor : StylesDark.whiteColor;
  }

  static Color selectedItemColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? merkleGreenColor : merkleBlueColor;
  }

  static Color textColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : merkleBlueColor;
  }

  static Color fieldColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? StylesDark.whiteColor.withOpacity(0.5)
        : Colors.grey;
  }

  static Color headerColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.primaryColor : StylesDark.greenColor;
  }

  static Color dividerColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.primaryColor : StylesDark.greyColor;
  }

  static Color subTextColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : merkleGrey40Color;
  }

  static Color iconColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? merkleElkremGreenColor : merkleBlueColor;
  }

  static Color headerColor2(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? StylesDark.primaryWithOpacityColor
        : StylesDark.greenColor;
  }

  static Color accentColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? StylesDark.primaryWithOpacityColor
        : StylesDark.greyColor;
  }

  static Color accentColor2(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? StylesDark.primaryWithOpacityColor
        : Colors.transparent;
  }

  static Color notificationColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : StylesDark.primaryColor;
  }

  static Color thumbColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.blueColor : StylesDark.greyColor;
  }

  static Color activeColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : StylesDark.greyColor;
  }

  static Color titleColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : StylesDark.greenColor;
  }

  static Color textProfileColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : StylesDark.backColor;
  }

  static Color textEmailProfileColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? merkleElkremGreenColor : merkleTealColor;
  }

  static Color? arrowProfileColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : null;
  }

  static Color textProfileLangColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? merklePlatinumColor : merkleTextColor;
  }

  static Color textTailColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? merklePlatinumColor : merkleTextColor;
  }

  static Color titleBoxSchedulingColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? merklePlatinumColor : textMerkleColor;
  }

  static Color subBoxSchedulingColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? merklePlatinumColor : textMerkleColor;
  }

  //* tabHomescreen Color
  static Color strategyColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.backColor : StylesDark.strategyColor;
  }

  static Color strategybelowcardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? StylesDark.strategybelowCardColor
        : StylesDark.whiteColor;
  }

  static Color cardHomeScreenColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? StylesDark.strategybelowCardColor
        : StylesDark.whiteColor;
  }

  static Color coinCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.coinCardColor : StylesDark.whiteColor;
  }

  static Color textcoinCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? StylesDark.tealColor
        : Color(000000).withOpacity(0.6);
  }

  static Color primaryScreenColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.backColor : StylesDark.whiteColor;
  }

  static Color titleNewsColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : StylesDark.blueColor;
  }

  static String iconIndicatorColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'merkle/tea_selected.svg'
        : 'merkle/blue_selected_2.svg';
  }

  static String btcAddictColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/btc-logo-2.svg'
        : 'merkle/bitcoinaddict-logo.svg';
  }

  static String cryptomindColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/cryptomind-logo-2.svg'
        : 'merkle/cryptomind-black.svg';
  }

  static String arrowInCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/arrow_right_dark.svg'
        : 'arrow_right.svg';
  }

  static String darkHotkeys1Color(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_hotkeys_1.svg'
        : "hotkeys/merkleHotkey.svg";
  }

  static String darExclusiveColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/exclu_icon.svg'
        : "hotkeys/exclu_icon.svg";
  }

  static String darkHotkeys2Color(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_hotkeys_2.svg'
        : "hotkeys/arrow_hotkeys.svg";
  }

  static String darkHotkeys3Color(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_hotkeys_3.svg'
        : "hotkeys/speaker_hotkey.svg";
  }

  static String darkHotkeys4Color(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_hotkeys_4.svg'
        : "hotkeys/news_hotkey.svg";
  }

  static String darkHotkeys5Color(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_hotkeys_5.svg'
        : 'hotkeys/headphone_hotkey.svg';
  }

  static String darkHamburgerColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_hamburger_2.svg'
        : 'merkle/hamburger.svg';
  }

  //*Base Screen
  static Gradient baseScreenColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? linearGradientDarkScreenBg
        : linearGradientScreenBg;
  }

  static Gradient darkcardChart(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: <Color>[
              merkleTealColor,
              merkleBlueColor
              // Color(0xff03002e),
              // Color(0xff020e41),
              // Color(0xff103a8c),
              // Color(0xff09af9f),
            ],
          )
        : LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment(0.2, 3.0),
            colors: <Color>[
              Color(0xff162A79),
              Color(0xff09AF9F),
            ],
          );
  }

  static Gradient darkstrategycard(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment(0.5, 4.5),
            colors: <Color>[
              Color(0x1F1F1F),
              Color(0x172A79),
              Color(0x242C2F),
            ],
          )
        : const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment(0.2, 3.0),
            colors: <Color>[
              Color(0xff162A79),
              Color(0xff09AF9F),
            ],
          );
  }

//* Dark tabProfile

  static Color tabProfileDarkmodeColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? Color(0xff121617) : StylesDark.whiteColor;
  }

  //* Custome theme darkmode
  static Color customThemeColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.backColor : StylesDark.whiteColor;
  }

//* Dark Kyc Screen

  static Color darkCardKYCColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? HexColor('#070C20') : StylesDark.whiteColor;
  }

  static Color dark_kycStepColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : merkleBlueColor;
  }

  static Color darkFontPlatinumColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.font_Platinam : StylesDark.gray40Dark;
  }

  static Color darkFontPlatinumMerkleBlueColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.font_Platinam : merkleBlueColor;
  }

  static Color darkFontLightblueColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.lightBlueDark : StylesDark.gray40Dark;
  }

  static Color darkLightblueMerkleBlue(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.lightBlueDark : merkleBlueColor;
  }

  static Color darkMerkleBlueLightColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? merkleBlueColor : Colors.white;
  }

  static Color darkBlackWhiteColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? Colors.black : Colors.white;
  }

  static Color darkLightblueWhiteColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.lightBlueDark : Colors.white;
  }

  static Color darkLightblueMerkleTeal(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.lightBlueDark : merkleTealColor;
  }

  static Color darkPlatinumWhiteColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.font_Platinam : Colors.white;
  }

  static Color darkGreenWhiteColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.font_Green : Colors.white;
  }

  static Color darkGreenBlueColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.font_Green : merkleBlueColor;
  }

  static Color darkgrey40WhiteColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.gray40Dark : Colors.white;
  }

  static Color darkcardQuickTransparentColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? StylesDark.cardquickmenu_dark
        : Colors.transparent;
  }

  static Color darkCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.card_color : Colors.white;
  }

  static Color dark_titleCard_Color(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : merkleBlueColor;
  }

  static Color darktitleSuccessCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : "#09AF9F".toColor();
  }

  static Color darktitlePleaseAuthorizeCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? HexColor('#F0932B') : "#9C880F".toColor();
  }

  static Color darkDetailsCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : "#687385".toColor();
  }

  static Color darkDropdownColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? HexColor('#070C20') : StylesDark.whiteColor;
  }

  static Color darkDisableDropdownColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? HexColor('#070C20') : merkleGrey10Color;
  }

  static Color darkTextTypeDropdownColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.platinum200 : Colors.black;
  }

  static Color darkTitleDropdownColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : "#30313D".toColor();
  }

  static Color darkTextFieldStep3KYCColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? HexColor('#070C20') : StylesDark.whiteColor;
  }

  static Color darkTextFieldZipcodeDisableColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? HexColor('#070C20') : merkleGrey10Color;
  }

  static Color darkTextFieldInnerFontColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    // Colors.white : Colors.black
    return vm.isDark == true ? StylesDark.platinum200 : Colors.black;
  }

  static Color darkTextFieldHintFontColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.platinum200 : "#6E768A".toColor();
  }

  static Color darkItemTitleFontColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.platinum200 : Color(0xFF3C4257);
  }

  static Color darkItemRadioFontColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.platinum200 : Colors.black;
  }

  static Color darkItemRichTitleFontColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.platinum200 : Colors.black;
  }

  static Color darkRichTextCustomFontFontColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.platinum200 : Color(0xFF3C4257);
  }

  static Color darkTextFieldStep3KYCFontColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : "#6E768A".toColor();
  }

  static Color darkNationalFontColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.platinum200 : Color(0xFF3C4257);
  }

  static Color darkradioTextColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.platinum200 : Colors.black;
  }

  static Color darkAssessRiskTextColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkAssessRiskScoreColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : merkleBlueColor;
  }

  static Color darkBottomFatcaTextDetailColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkBottomFatcaTitleTextDetailColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : merkleBlueColor;
  }

  static Color darkDetailsTextFatcaColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Color(0xFF687385);
  }

  static Color darkCitizenTextColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkBottomFatcaBorderCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? Colors.transparent : merkleBlueColor;
  }

  // static Color darkTitleCardProgressingColor(BuildContext context) {
  //   final vm = context.watch<ViewModel>();
  //   return vm.isDark == true ? StylesDark.whiteColor : "#FFA800".toColor();
  // }

  static Color darkBorderCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : merkleBlueColor;
  }

  static Color darkLiveNessTeaBlackColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : Colors.black;
  }

  static Color darkLiveNessWhiteBlackColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkDopaTeaBlueColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : merkleBlueColor;
  }

  static Color darkDopaWhiteBlackColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkDopaWhiteGreyColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : "#1A1F36".toColor();
  }

  static Color darkDopaWhiteGreyTitletextColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : "#3C4257".toColor();
  }

  static Color darkDopaDarkBlueWhiteColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? HexColor('#070C20') : StylesDark.whiteColor;
  }

  static Color darkDopaTeaDeepBlueColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : "#000090".toColor();
  }

  static Color darkTitleBankColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkFatcaWhiteGreyColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Color(0xFF687385);
  }

  static Color darkFatcaWhiteBlackColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkConfirmEmailWhiteBlackColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkConfirmWhiteGreyColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : merkleGrey40Color;
  }

  static Color darkConfirmTeaBlueColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : merkleBlueColor;
  }

  static Color darkContractCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? HexColor('#070C20') : StylesDark.whiteColor;
  }

  static Color darkContractWhiteBlackColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkContractTeaBlueColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.tealColor : merkleBlueColor;
  }

  static String darkIconCardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_badge_icon_mail.svg'
        : 'merkle/badge_icon_mail.svg';
  }

  static Color darkgeneralInfoWhiteBlackColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkkycProceedWhiteBlackColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : Colors.black;
  }

  static Color darkkycProceedWhiteBlueColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : merkleBlueColor;
  }

  static Color darkkycProceedWhiteGreyColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true ? StylesDark.whiteColor : merkleGrey40Color;
  }

  static String darkIconCardIdcardColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_badge_icon_idcard.svg'
        : 'merkle/badge_icon_idcard.svg';
  }

  static String darkIconCardShieldColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_badge_icon_shield.svg'
        : 'merkle/badge_icon_shield.svg';
  }

  static String darkIconCardListColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_badge_icon_list.svg'
        : 'merkle/badge_icon_list.svg';
  }

  static String darkArrowButtomColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_arrow_bottom.svg'
        : 'arrow_bottom.svg';
  }

  static String darkActiveCheckboxColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_active_radio.svg'
        : 'merkle/active_radio.svg';
  }

  static String darkInActiveCheckboxColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_inactive_radio.svg'
        : "inactive_radio.svg";
  }

  static String darkIconConfirmKYCFailedColor(BuildContext context) {
    final vm = context.watch<ViewModel>();
    return vm.isDark == true
        ? 'dark_merkle/dark_logo_merkle.svg'
        : "merkle/logo_merkle.svg";
  }
}
