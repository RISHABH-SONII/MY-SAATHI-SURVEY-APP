import 'package:flutter/material.dart';
import 'package:research_app/appTheme/appColors.dart';


class RememberSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const RememberSwitch({super.key, required this.value, required this.onChanged});

  @override
  RememberSwitchState createState() => RememberSwitchState();
}

class RememberSwitchState extends State<RememberSwitch> with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Alignment> _circleAnimation;
  bool isFirstCircleVisible = false;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(vsync: this, duration: const Duration(milliseconds: 300));
    _circleAnimation = AlignmentTween(
      begin: widget.value ? Alignment.centerRight : Alignment.centerLeft,
      end: widget.value ? Alignment.centerLeft : Alignment.centerRight,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (_animationController.isCompleted) {
          _animationController.reverse();
        } else {
          _animationController.forward();
        }
        widget.onChanged(!widget.value);
        setState(() {
          isFirstCircleVisible = !isFirstCircleVisible;
        });
      },
      child: Container(
        width: 30.0,
        height: 17.0,
        decoration: BoxDecoration(
          border: Border.all(color: boxShadowColor, width: 1),
          borderRadius: BorderRadius.circular(30),
          color: Colors.white,
        ),
        child: Stack(
          children: [
            Align(
              alignment: _circleAnimation.value,
              child: Container(
                  alignment: widget.value
                      ? ((Directionality.of(context) == TextDirection.rtl) ? Alignment.centerLeft : Alignment.centerRight)
                      : ((Directionality.of(context) == TextDirection.rtl) ? Alignment.centerRight : Alignment.centerLeft),
                  child: Container(
                    width: 14.0,
                    height: 15.0,
                    decoration: BoxDecoration(
                      border: Border.all(color: boxShadowColor, width: 2),
                      color: widget.value ? themeColor : boxShadowColor,
                      shape: BoxShape.circle,
                    ),
                  )),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
