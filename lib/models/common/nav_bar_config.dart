import 'package:PiliPlus/common/widgets/custom_icon.dart';
import 'package:PiliPlus/models/common/enum_with_label.dart';
import 'package:PiliPlus/pages/dynamics/view.dart';
import 'package:PiliPlus/pages/fav/view.dart';
import 'package:PiliPlus/pages/history/view.dart';
import 'package:PiliPlus/pages/home/view.dart';
import 'package:PiliPlus/pages/later/view.dart';
import 'package:PiliPlus/pages/mine/view.dart';
import 'package:PiliPlus/pages/setting/view.dart';
import 'package:PiliPlus/pages/subscription/view.dart';
import 'package:material_ui/material_ui.dart';

enum NavigationBarType implements EnumWithLabel {
  home(
    '首页',
    Icon(Icons.home_outlined),
    Icon(Icons.home),
    HomePage(),
    defaultVisible: true,
  ),
  dynamics(
    '动态',
    Icon(CustomIcons.motion_photos_on_outlined),
    Icon(CustomIcons.motion_photos_on),
    DynamicsPage(),
    defaultVisible: true,
  ),
  mine(
    '我的',
    Icon(Icons.person_outline),
    Icon(Icons.person),
    MinePage(),
    defaultVisible: true,
  ),
  history(
    '观看记录',
    Icon(CustomIcons.history),
    Icon(CustomIcons.history),
    HistoryPage(),
  ),
  subscription(
    '我的订阅',
    Icon(CustomIcons.subscriptions_outlined),
    Icon(CustomIcons.subscriptions_outlined),
    SubPage(),
  ),
  later(
    '稍后再看',
    Icon(CustomIcons.watch_later_outlined),
    Icon(CustomIcons.watch_later_outlined),
    LaterPage(),
  ),
  fav(
    '我的收藏',
    Icon(CustomIcons.star_favorite_line),
    Icon(CustomIcons.star_favorite_solid),
    FavPage(),
  ),
  setting(
    '设置',
    Icon(Icons.settings_outlined),
    Icon(Icons.settings),
    SettingPage(),
  ),
  ;

  @override
  final String label;
  final Icon icon;
  final Icon selectIcon;
  final Widget page;
  final bool defaultVisible;

  const NavigationBarType(
    this.label,
    this.icon,
    this.selectIcon,
    this.page, {
    this.defaultVisible = false,
  });
}