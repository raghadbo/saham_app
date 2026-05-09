import 'package:flutter/material.dart';

enum TooltipPosition { top, bottom }

class StepData {
  final String title;
  final TooltipPosition tooltipPosition;
  final Widget highlightWidget;
  final BoxShape shape;
  final double? forceArrowXOffset;

  StepData({
    required this.title,
    required this.tooltipPosition,
    required this.highlightWidget,
    required this.shape,
    this.forceArrowXOffset,
  });
}
