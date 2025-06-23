import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:research_app/appTheme/appColors.dart';
import 'package:research_app/components/SUD_Scale/sudScale_service.dart';
import 'package:research_app/components/contentProvider.dart';
import 'package:research_app/components/headingProvider.dart';
import 'package:research_app/routes/appPages.dart';
import 'package:research_app/utils/appextensions.dart';

class SudScale extends StatelessWidget {
  final String sudContent;
  final bool isContentEmpty;
  final bool isScaleValueExplain;
  final bool isLearnMoreButtonVisible;
  final bool isDashValue;
  final bool useCustomContent;

  SudScale(
      {super.key,
      required this.sudContent,
      this.isContentEmpty = false,
      this.isScaleValueExplain = true,
      this.isLearnMoreButtonVisible = true,
      this.isDashValue = false,
        this.useCustomContent = false,});

  // final SudScaleController controller = Get.put(SudScaleController());
  final SudScaleService service = Get.find<SudScaleService>();

  @override
  Widget build(BuildContext context) {
    return isContentEmpty
        ? Column(
            children: [
              Center(
                child: Column(
                  children: [
                    Obx(() => HeadingProvider(
                          content: "${service.sliderValue.value.toInt()}",
                        )),
                    2.kh,
                    isScaleValueExplain == true
                        ? Obx(() => ContentProvider(
                              content: useCustomContent
                                  ? service.getCustomSudContent(service.sliderValue.value.toInt())
                                  : service.SudScaleContent[
                              service.sliderValue.value.toInt()],
                              // service.SudScaleContent[
                              //     service.sliderValue.value.toInt()],
                              align: TextAlign.center,
                            ))
                        : const SizedBox()
                  ],
                ),
              ),
              30.kh, // Instead of `70.kh`
              Obx(
                () => SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                      tickMarkShape:
                          const RoundSliderTickMarkShape(tickMarkRadius: 0),
                      trackHeight: 2.0,
                      activeTrackColor: themeColor,
                      inactiveTrackColor: Colors.grey,
                      thumbColor: themeColor,
                      thumbShape:
                          const RoundSliderThumbShape(enabledThumbRadius: 12.0),
                      trackShape:
                          DashedSliderTrackShape(isDashedValue: isDashValue),
                      //rangeValueIndicatorShape: null
                      valueIndicatorColor: themeColor),
                  child: Slider(
                    value: service.sliderValue.value,
                    min: 0,
                    max: 10,
                    divisions: 10,
                    label: service.sliderValue.value.round().toString(),
                    onChanged: (double value) {
                      service.sliderValue.value = value;
                    },
                  ),
                ),
              ),
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ContentProvider(
                fontSize: 15,
                content: sudContent,
              ),
              20.kh, // Instead of `70.kh`
              Center(
                child: Column(
                  children: [
                    Obx(() => HeadingProvider(
                          content: "${service.sliderValue.value.toInt()}",
                        )),
                    10.kh, // Responsive Spacing
                    isScaleValueExplain == true
                        ? Obx(() => ContentProvider(
                              content: useCustomContent
                                  ? service.getCustomSudContent(service.sliderValue.value.toInt())
                                  : service.SudScaleContent[
                              service.sliderValue.value.toInt()],
                              // service.SudScaleContent[
                              //     service.sliderValue.value.toInt()],
                              align: TextAlign.center,
                            ))
                        : const SizedBox()
                  ],
                ),
              ),
              isScaleValueExplain == true ? 20.kh : 0.kh,// Instead of `70.kh`
              Obx(
                () => SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                      tickMarkShape:
                          const RoundSliderTickMarkShape(tickMarkRadius: 0),
                      trackHeight: 2.0,
                      activeTrackColor: themeColor,
                      inactiveTrackColor: Colors.grey,
                      thumbColor: themeColor,
                      thumbShape:
                          const RoundSliderThumbShape(enabledThumbRadius: 12.0),
                      trackShape:
                          DashedSliderTrackShape(isDashedValue: isDashValue),
                      //rangeValueIndicatorShape: null
                      valueIndicatorColor: themeColor),
                  child: Slider(
                    value: service.sliderValue.value,
                    min: 0,
                    max: 10,
                    divisions: 10,
                    label: service.sliderValue.value.round().toString(),
                    onChanged: (double value) {
                      service.sliderValue.value = value;
                    },
                  ),
                ),
              ),
              15.kh, // Instead of `105.kh`
              isLearnMoreButtonVisible == true
                  ? InkWell(
                      onTap: () {
                        Get.toNamed(Routes.sudScaleDescription);
                      },
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            boxShadow: [
                              BoxShadow(
                                color: themeColor.withOpacity(0.1),
                              )
                            ]),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.auto_awesome,
                              color: themeColor,
                              size: 17,
                            ),
                            5.kw, // Space between icon and text
                            const ContentProvider(
                                content: "Learn more about the SUD scale.",
                                color: themeColor),
                          ],
                        ),
                      ),
                    )
                  : const SizedBox(),
              5.kh, // Responsive bottom spacing
            ],
          );
  }
}

class DashedSliderTrackShape extends SliderTrackShape {
  final bool isDashedValue;

  DashedSliderTrackShape({this.isDashedValue = false});

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required Animation<double> enableAnimation,
    bool isDiscrete = false,
    bool isEnabled = false,
    required RenderBox parentBox,
    Offset? secondaryOffset,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required Offset thumbCenter,
  }) {
    final Paint paint = Paint()
      ..color = sliderTheme.inactiveTrackColor ?? Colors.grey
      ..strokeWidth = sliderTheme.trackHeight ?? 4.0
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final double trackWidth = parentBox.size.width - 30; // Adjust for padding
    final double trackStart = offset.dx + 20; // Start point of track
    final double trackEnd = trackStart + trackWidth;
    final int divisions = 10; // Number of slider divisions (0 to 10)
    final double totalSegments = divisions * 2; // Each step has a dash & space
    final double segmentWidth = trackWidth / totalSegments; // Width per segment

    double currentX = trackStart;

    for (int i = 0; i < divisions; i++) {
      // Draw dashes
      context.canvas.drawLine(
        Offset(currentX, thumbCenter.dy),
        Offset(currentX + segmentWidth, thumbCenter.dy),
        paint,
      );
      currentX += segmentWidth * 2; // Move to the next dashed position
    }

    // Draw "0" and "10" only if isDashedValue is true
    if (isDashedValue) {
      final TextPainter textPainter0 = _buildTextPainter("0");
      final TextPainter textPainter10 = _buildTextPainter("10");
      final TextPainter label0 =
          _buildTextPainter("Not\nEnjoyable", fontSize: 13);
      final TextPainter label10 =
          _buildTextPainter("Extremely\nEnjoyable", fontSize: 13);
      textPainter0.paint(
          context.canvas, Offset(trackStart - 10, thumbCenter.dy + 15));
      textPainter10.paint(
          context.canvas, Offset(trackEnd - 25, thumbCenter.dy + 15));
      label0.paint(
          context.canvas, Offset(trackStart - 17, thumbCenter.dy + 35));
      label10.paint(context.canvas, Offset(trackEnd - 45, thumbCenter.dy + 35));
    }
  }

  TextPainter _buildTextPainter(String text, {double fontSize = 15}) {
    return TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
            fontSize: fontSize,
            color: Colors.black,
            fontWeight: FontWeight.normal),
      ),
      textAlign: TextAlign.start,
      textDirection: TextDirection.ltr,
    )..layout();
  }

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    return Rect.fromLTWH(
      offset.dx + 20, // Align with dashes
      offset.dy +
          (parentBox.size.height / 2) -
          ((sliderTheme.trackHeight ?? 4.0) / 2),
      parentBox.size.width - 40, // Match track width calculation
      sliderTheme.trackHeight ?? 4.0,
    );
  }
}
