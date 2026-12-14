import 'package:PiliPlus/models/common/enum_with_label.dart';

/// 补帧（运动插帧 / Frame Rate Conversion）目标帧率档位。
///
/// 仅 iOS 26+ 且走 media_kit_video 软件渲染（TextureSW）时生效，
/// 底层为 VideoToolbox VTLowLatencyFrameInterpolationConfiguration。
enum FrameInterpolationType with EnumWithLabel {
  disable('关闭'),
  fps60('60帧'),
  fps120('120帧'),
  ;

  @override
  final String label;
  const FrameInterpolationType(this.label);

  bool get enabled => this != disable;

  double get targetFps => this == fps120 ? 120 : 60;
}
