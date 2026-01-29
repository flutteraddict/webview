import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

const String appFontFamily = 'NeoSansArabic';
double? linesHeight = 1.15;
double? htmlLinesHeight = 1.15;

// bool get isDark => ThemeService().isSavedDarkMode;

const Color colorMain = Color(0xFFEA6913);
const Color colorBabyBlue = Color(0xFFDDE0E9);
const Color colorGreen = Color(0xFF30B886);
const Color colorBlack = Color(0xFF14171A);
const Color colorWhite = Color(0xFFffffff);
const Color colorDarkGrey = Color(0xFF657786);
const Color colorGrey = Color(0xFFA3A3A3);
const Color colorLightGrey = Color(0xFF707070);

const Color colorPrimary = Colors.black;
const Color colorTransparent = Color(0x00000000);
const Color colorDisable = Color(0xFF848484);
const Color colorDisable2 = Color(0xFF001F32);
const Color colorWarring = Color(0xFFC10808);
const Color primaryColorLight = Color(0xFFEA6913);
const Color colorSecondary = Color(0xFFEA6913);

Color get offWhite => const Color(0xFFF6FAFB);

Color get colorBG => const Color(0xFFF6FAFB);

const Color colorTitle = Color(0xFFFFFFFF);
const Color colorButtonBG = Color(0xFF30B886);
const Color colorHint = Color(0xFF848484);
const Color colorSubTitle = Color(0xFFEA5858);
const Color colorDialogTitle = Color(0xFF014472);
const Color colorCaption = Color(0xFF09578A);
const Color colorDivider = Color(0x80E4E4E6);
const Color colorBadge = Color(0xFFD90000);
const Color colorBadgeTxt = Color(0xFFFFFFFF);
const Color colorContainer = Color(0xFFFFFFFF);
const Color colorContainerBorder = Color(0xFFE6F3FF);

const Color colorNavigationBackground = Color(0xFFFFFFFF);
const Color colorNavigationSelected = Color(0xFFEFAB8D);
const Color colorNavigationUnSelected = Color(0xFF727D8A);
const Color colorSliderSelected = Color(0xFFFFFFFF);
const Color colorSliderUnSelected = Color(0x59FFFFFF);

const Color colorServiceBG = Color(0x0A142C43);
const Color colorCategoryBG = Color(0x24142C43);

const Gradient appGradient = LinearGradient(
  begin: FractionalOffset.topLeft,
  end: FractionalOffset.bottomRight,
  colors: [
    Color(0xFF26B0CC),
    Color(0xFF2491D0),
  ],
);

final double radius1 = 1.r;
final double radius5 = 5.r;
final double radius8 = 8.r;
final double radius10 = 10.r;
final double radius15 = 15.r;
final Color gray100 = Colors.grey[100]!;
final Color gray200 = Colors.grey[200]!;
final Color gray300 = Colors.grey[300]!;
final Radius circularRadius5 = Radius.circular(radius5);
final Radius circularRadius8 = Radius.circular(radius8);
final Radius circularRadius10 = Radius.circular(radius10);
final Radius circularRadius15 = Radius.circular(radius15);
final BorderRadiusGeometry borderRadius5All = BorderRadius.all(circularRadius5);
final BorderRadiusGeometry borderRadius8All = BorderRadius.all(circularRadius8);
final BorderRadiusGeometry borderRadius8Bottom =
    BorderRadius.vertical(bottom: circularRadius8);
final BorderRadiusGeometry borderRadius8Top =
    BorderRadius.vertical(top: circularRadius8);
final BorderRadiusGeometry borderRadius10Top =
    BorderRadius.vertical(top: circularRadius10);
final BorderRadiusGeometry borderRadius10All =
    BorderRadius.all(circularRadius10);
final BorderRadiusGeometry borderRadius15All =
    BorderRadius.all(circularRadius15);
final BorderRadiusGeometry borderRadius15Top =
    BorderRadius.vertical(top: circularRadius15);
final BoxBorder blueBoxBorder1r = Border.all(
  color: colorContainerBorder,
  width: radius1,
  // strokeAlign: StrokeAlign.outside,
);
final BorderSide blueBorderSide1r = BorderSide(
  color: colorContainerBorder,
  width: radius1,
  // strokeAlign: StrokeAlign.outside,
);

const BoxDecoration boxDecorationCircle = BoxDecoration(shape: BoxShape.circle);
final BoxDecoration boxDecorationCircleBorder =
    boxDecorationCircle.copyWith(border: blueBoxBorder1r);
final BoxDecoration whiteBoxDecorationCircle =
    boxDecorationCircle.copyWith(color: colorWhite);
final BoxDecoration whiteBoxDecorationCircleBorder =
    boxDecorationCircleBorder.copyWith(color: colorWhite);
final BoxDecoration darkBoxDecorationCircle =
    boxDecorationCircle.copyWith(color: colorContainer);
final BoxDecoration darkBoxDecorationCircleBorder =
    boxDecorationCircleBorder.copyWith(color: colorContainer);

final BoxDecoration boxDecoration5All =
    BoxDecoration(borderRadius: borderRadius5All);
final BoxDecoration boxDecoration5AllBorder =
    boxDecoration5All.copyWith(border: blueBoxBorder1r);
final BoxDecoration whiteBoxDecoration5All =
    boxDecoration5All.copyWith(color: colorWhite);
final BoxDecoration whiteBoxDecoration5AllBorder =
    boxDecoration5AllBorder.copyWith(color: colorWhite);
final BoxDecoration darkBoxDecoration5All =
    boxDecoration5All.copyWith(color: colorContainer);
final BoxDecoration darkBoxDecoration5AllBorder =
    boxDecoration5AllBorder.copyWith(color: colorContainer);

final BoxDecoration boxDecoration8All =
    BoxDecoration(borderRadius: borderRadius8All);
final BoxDecoration boxDecoration8AllBorder =
    boxDecoration8All.copyWith(border: blueBoxBorder1r);
final BoxDecoration whiteBoxDecoration8AllBorder =
    boxDecoration8AllBorder.copyWith(color: colorWhite);
final BoxDecoration darkBoxDecoration8All =
    boxDecoration8All.copyWith(color: colorContainer);
final BoxDecoration darkBoxDecoration8AllBorder =
    boxDecoration8AllBorder.copyWith(color: colorContainer);

final BoxDecoration boxDecoration8Bottom =
    BoxDecoration(borderRadius: borderRadius8Bottom);
final BoxDecoration boxDecoration8BottomBorder =
    boxDecoration8Bottom.copyWith(border: blueBoxBorder1r);
final BoxDecoration whiteBoxDecoration8BottomBorder =
    boxDecoration8BottomBorder.copyWith(color: colorWhite);

final BoxDecoration boxDecoration8Top =
    BoxDecoration(borderRadius: borderRadius8Top);
final BoxDecoration boxDecoration8TopBorder =
    boxDecoration8Top.copyWith(border: blueBoxBorder1r);
final BoxDecoration whiteBoxDecoration8TopBorder =
    boxDecoration8TopBorder.copyWith(color: colorWhite);
final BoxDecoration darkBoxDecoration8TopBorder =
    boxDecoration8TopBorder.copyWith(color: colorContainer);

final BoxDecoration boxDecoration10Top =
    BoxDecoration(borderRadius: borderRadius10Top);
final BoxDecoration boxDecoration10TopBorder =
    boxDecoration10Top.copyWith(border: blueBoxBorder1r);
final BoxDecoration whiteBoxDecoration10TopBorder =
    boxDecoration10TopBorder.copyWith(color: colorWhite);
final BoxDecoration darkBoxDecoration10Top =
    boxDecoration10Top.copyWith(color: colorContainer);
final BoxDecoration darkBoxDecoration10TopBorder =
    boxDecoration10TopBorder.copyWith(color: colorContainer);

final BoxDecoration boxDecoration10All =
    BoxDecoration(borderRadius: borderRadius10All);
final BoxDecoration boxDecoration10AllBorder =
    boxDecoration10All.copyWith(border: blueBoxBorder1r);
final BoxDecoration whiteBoxDecoration10All =
    boxDecoration10All.copyWith(color: colorWhite);
final BoxDecoration whiteBoxDecoration10AllBorder =
    boxDecoration10AllBorder.copyWith(color: colorWhite);

final ShapeBorder appbarShape = RoundedRectangleBorder(
  side: blueBorderSide1r,
  borderRadius: borderRadius8Bottom,
);
final ShapeBorder bottomSheetShape = RoundedRectangleBorder(
  borderRadius: borderRadius15Top,
);
final BoxDecoration dialogBoxDecoration = BoxDecoration(
  borderRadius: borderRadius15All,
  color: colorBG,
  boxShadow: [
    BoxShadow(
      color: Colors.black26,
      blurRadius: 10.r,
      offset: const Offset(0.0, 10.0),
    ),
  ],
);

class MyTextStyle {
  static ThemeData get _appTheme => Get.theme;

  static TextTheme get _textTheme => _appTheme.textTheme;

  static TextStyle get normalStyle =>
      const TextStyle(fontFamily: appFontFamily);

  static TextStyle get appBarStyle => TextStyle(
        fontFamily: appFontFamily,
        fontSize: 17.sp,
        fontWeight: FontWeight.bold,
        color: colorTitle,
      );

  static TextStyle get bottomNavigationStyle =>
      TextStyle(fontFamily: appFontFamily, fontSize: 11.sp);

  static TextStyle get myWhiteTitle =>
      _textTheme.titleMedium!.copyWith(color: Colors.white);

  static TextStyle get myWhiteBoldTitle => _textTheme.titleMedium!
      .copyWith(fontWeight: FontWeight.bold, color: Colors.white);

  static TextStyle get myWhiteBoldSubTitle => _textTheme.titleSmall!
      .copyWith(fontWeight: FontWeight.bold, color: Colors.white);

  static TextStyle get myBlackTitle => _textTheme.titleMedium!;

  static TextStyle get myBlackBoldTitle => _textTheme.titleMedium!.copyWith(
        fontWeight: FontWeight.bold,
        fontFamily: appFontFamily,
      );

  static TextStyle get myWhiteSubTitle =>
      _textTheme.titleSmall!.copyWith(color: Colors.white);

  static TextStyle get myBlackSubTitle =>
      _textTheme.titleSmall!.copyWith(color: Colors.black);

  static TextStyle get myPrimarySubTitle =>
      _textTheme.titleSmall!.copyWith(color: _appTheme.primaryColor);

  static TextStyle get myPrimaryTitle =>
      _textTheme.titleMedium!.copyWith(color: _appTheme.primaryColor);

  static TextStyle get mySecondarySubTitle =>
      _textTheme.titleSmall!.copyWith(color: _appTheme.colorScheme.secondary);

  static TextStyle get mySecondaryTitle =>
      _textTheme.titleMedium!.copyWith(color: _appTheme.colorScheme.secondary);

  static TextStyle get myBlackBoldSubTitle => _textTheme.titleSmall!
      .copyWith(fontWeight: FontWeight.bold, fontFamily: appFontFamily);

  static TextStyle get greySubTitle =>
      _textTheme.titleSmall!.copyWith(color: Colors.grey);

  static TextStyle get myErrorSubTitle =>
      _textTheme.titleSmall!.copyWith(color: Colors.red);

  /// HTML subtitle style (requires flutter_html package if needed)
  /// Note: This method is commented out as flutter_html was removed from dependencies
  /// Uncomment and add flutter_html to pubspec.yaml if HTML rendering is needed
  /*
  static Map<String, Style> htmlSubTitle({
    int? lines,
    TextOverflow? textOverflow,
    Color? color,
  }) {
    return {
      "html": Style(
        lineHeight: LineHeight(htmlLinesHeight),
        fontFamily: appFontFamily,
        maxLines: lines,
        textOverflow: textOverflow,
        color: color ?? Colors.black,
      ),
    };
  }
  */
}
