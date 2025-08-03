
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

enum AppIconsName {
  about,
  addFolder,
  cards,
  charts,
  check,
  delete,
  edit,
  home,
  image,
  notifications,
  people,
  person,
  priority,
  privacy,
  back,
  settings,
  share,
  shuffle,
  timer,
  translate,
  up,
  down,
  uncheckBox

}

class AppIcons extends StatelessWidget {
  final AppIconsName icon;
  final double size;
  final Color? color;
  final  int opacity;
 const AppIcons({required this.icon, this.size = 24, this.color, this.opacity = 255});
  static const String _mainPath = "assets/svgs/icons";
  static Map<AppIconsName, String> get _iconPaths => {
    AppIconsName.delete: '$_mainPath/delete.svg',
    AppIconsName.settings: '$_mainPath/settings.svg',
    AppIconsName.share: '$_mainPath/share.svg',
    AppIconsName.shuffle: '$_mainPath/shuffle.svg',
    AppIconsName.timer: '$_mainPath/timer.svg',
    AppIconsName.translate: '$_mainPath/translate.svg',
    AppIconsName.up: '$_mainPath/up.svg',
    AppIconsName.back: '$_mainPath/back.svg',
    AppIconsName.about: '$_mainPath/about.svg',
    AppIconsName.addFolder: '$_mainPath/add_folder.svg',
    AppIconsName.cards: '$_mainPath/cards.svg',
    AppIconsName.charts: '$_mainPath/charts.svg',
    AppIconsName.check: '$_mainPath/check.svg',
    AppIconsName.edit: '$_mainPath/edit.svg',
    AppIconsName.home: '$_mainPath/home.svg',
    AppIconsName.image: '$_mainPath/image.svg',
    AppIconsName.notifications: '$_mainPath/notifications.svg',
    AppIconsName.people: '$_mainPath/people.svg',
    AppIconsName.person: '$_mainPath/person.svg',
    AppIconsName.priority: '$_mainPath/priority.svg',
    AppIconsName.privacy: '$_mainPath/privacy.svg',
    AppIconsName.down: '$_mainPath/down.svg',
    AppIconsName.uncheckBox: '$_mainPath/uncheck_box.svg',
    
  };
  bool matchTextDirection() {
    switch (icon) {
      case AppIconsName.back:
        return true;
      case AppIconsName.up:
        return false;  
      case AppIconsName.check:
      
        return false;
      


      default:
        return true;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_iconPaths[icon] == null) {
      return const SizedBox();
    }
    return SvgPicture.asset(
      _iconPaths[icon]!,
      height: size.h,
      width: size.w,
      colorFilter: ColorFilter.mode(
        color?.withAlpha(opacity) ?? Colors.transparent,
        BlendMode.srcATop,
      ),
      matchTextDirection: matchTextDirection(),
    );
  }
}
