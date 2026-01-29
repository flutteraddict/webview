/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsLauncherGen {
  const $AssetsLauncherGen();

  /// File path: assets/launcher/AppIcon@3x.png
  AssetGenImage get appIcon3x =>
      const AssetGenImage('assets/launcher/AppIcon@3x.png');

  /// File path: assets/launcher/ic_launcher_background.png
  AssetGenImage get icLauncherBackground =>
      const AssetGenImage('assets/launcher/ic_launcher_background.png');

  /// File path: assets/launcher/ic_launcher_foreground.png
  AssetGenImage get icLauncherForeground =>
      const AssetGenImage('assets/launcher/ic_launcher_foreground.png');

  /// List of all assets
  List<AssetGenImage> get values => [
    appIcon3x,
    icLauncherBackground,
    icLauncherForeground,
  ];
}

class $AssetsSvgGen {
  const $AssetsSvgGen();

  /// File path: assets/svg/board-games-set.svg
  String get boardGamesSet => 'assets/svg/board-games-set.svg';

  /// File path: assets/svg/child.svg
  String get child => 'assets/svg/child.svg';

  /// File path: assets/svg/google-play-games-alt.svg
  String get googlePlayGamesAlt => 'assets/svg/google-play-games-alt.svg';

  /// File path: assets/svg/ic_cart.svg
  String get icCart => 'assets/svg/ic_cart.svg';

  /// File path: assets/svg/ic_categories.svg
  String get icCategories => 'assets/svg/ic_categories.svg';

  /// File path: assets/svg/ic_home.svg
  String get icHome => 'assets/svg/ic_home.svg';

  /// File path: assets/svg/ic_more.svg
  String get icMore => 'assets/svg/ic_more.svg';

  /// File path: assets/svg/ic_profile.svg
  String get icProfile => 'assets/svg/ic_profile.svg';

  /// File path: assets/svg/ic_settings.svg
  String get icSettings => 'assets/svg/ic_settings.svg';

  /// File path: assets/svg/kids.svg
  String get kids => 'assets/svg/kids.svg';

  /// File path: assets/svg/profile.svg
  String get profile => 'assets/svg/profile.svg';

  /// File path: assets/svg/soccer-ball.svg
  String get soccerBall => 'assets/svg/soccer-ball.svg';

  /// List of all assets
  List<String> get values => [
    boardGamesSet,
    child,
    googlePlayGamesAlt,
    icCart,
    icCategories,
    icHome,
    icMore,
    icProfile,
    icSettings,
    kids,
    profile,
    soccerBall,
  ];
}

class Assets {
  const Assets._();

  static const $AssetsLauncherGen launcher = $AssetsLauncherGen();
  static const $AssetsSvgGen svg = $AssetsSvgGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName, {this.size, this.flavors = const {}});

  final String _assetName;

  final Size? size;
  final Set<String> flavors;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = true,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.medium,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({AssetBundle? bundle, String? package}) {
    return AssetImage(_assetName, bundle: bundle, package: package);
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
