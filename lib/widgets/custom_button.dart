import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_text.dart';

class CustomButton extends StatefulWidget {
  CustomButton({
    super.key,
    this.buttonType = 'elevated',
    required this.buttonName,
    this.fontColor = Colors.black,
    required this.onPressed,
    this.outlineColor = Colors.black,
  });

  String buttonType;
  String buttonName;
  Color fontColor;
  Color outlineColor;
  VoidCallback? onPressed;

  @override
  State<CustomButton> createState() => CustomButtonState();
}

class CustomButtonState extends State<CustomButton> {
  @override
  Widget build(BuildContext context) {
    final type = widget.buttonType.toLowerCase();
    final padding = EdgeInsets.symmetric(
      horizontal: 30.w,
      vertical: 10.h,
    );
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10.r),
    );

    if (type == 'outlined') {
      return OutlinedButton(
        onPressed: widget.onPressed,
        style: OutlinedButton.styleFrom(
          padding: padding,
          shape: shape,
          side: BorderSide(color: widget.outlineColor),
        ),
        child: CustomText(
          text: widget.buttonName,
          fontSize: 12.sp,
          color: widget.fontColor,
        ),
      );
    } else if (type == 'text') {
      return TextButton(
        onPressed: widget.onPressed,
        style: TextButton.styleFrom(
          padding: padding,
          shape: shape,
        ),
        child: CustomText(
          text: widget.buttonName,
          fontSize: 12.sp,
          color: widget.fontColor,
        ),
      );
    } else {
      return ElevatedButton(
        onPressed: widget.onPressed,
        style: ElevatedButton.styleFrom(
          padding: padding,
          shape: shape,
        ),
        child: CustomText(
          text: widget.buttonName,
          fontSize: 12.sp,
          color: widget.fontColor,
        ),
      );
    }
  }
}