import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ButtonsWidget extends StatelessWidget {
  ButtonsWidget({
    super.key,
    required this.contentB1,
    required this.onPressed1,
    required this.buttonBackgroundColor1,
    required this.buttonForgroundColor1,
    required this.contentB2,
    required this.onPressed2,
    required this.buttonBackgroundColor2,
    required this.buttonForgroundColor2,
    required this.contentB3,
    required this.onPressed3,
    required this.buttonBackgroundColor3,
    required this.buttonForgroundColor3,
    required this.contentB4,
    required this.onPressed4,
    required this.buttonBackgroundColor4,
    required this.buttonForgroundColor4,
  });

  final String contentB1, contentB2, contentB3, contentB4;
  final Color buttonBackgroundColor1,
      buttonBackgroundColor2,
      buttonBackgroundColor3,
      buttonBackgroundColor4;
  final Color buttonForgroundColor1,
      buttonForgroundColor2,
      buttonForgroundColor3,
      buttonForgroundColor4;
  final Function(String) onPressed1,onPressed2,onPressed3,onPressed4;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ElevatedButton(
          onPressed: ()=> onPressed1(contentB1),
          child: Text(
            contentB1,
            style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w500),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonBackgroundColor1,
            foregroundColor: buttonForgroundColor1,
            minimumSize: Size(77.5.w, 77.5.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40.r),
            ),
          ),
        ),
        ElevatedButton(
          onPressed: ()=> onPressed2(contentB2),
          child: Text(contentB2, style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w500),),
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonBackgroundColor2,
            foregroundColor: buttonForgroundColor2,
            minimumSize: Size(77.5.w, 77.5.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40.r),
            ),
          ),
        ),
        ElevatedButton(
          onPressed:()=> onPressed3(contentB3),
          child: Text(contentB3, style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w500),),
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonBackgroundColor3,
            foregroundColor: buttonForgroundColor3,
            minimumSize: Size(77.5.w, 77.5.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40.r),
            ),
          ),
        ),
        ElevatedButton(
          onPressed: ()=> onPressed4(contentB4),
          child: Text(contentB4, style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w500),),
          style: ElevatedButton.styleFrom(
            backgroundColor: buttonBackgroundColor4,
            foregroundColor: buttonForgroundColor4,
            minimumSize: Size(77.5.w, 77.5.h),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(40.r),
            ),
          ),
        ),
      ],
    );
  }
}
