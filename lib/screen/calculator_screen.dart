import 'package:calculator/widgets/button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({super.key});

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  String display = "0", operator = "";
  double num1 = 0, num2 = 0;
  bool isNewNum = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0E0E0E),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.only(left: 24.w, right: 24.w, bottom: 10.h),
              width: double.infinity.w,
              height: 304.5.h,
              color: Color(0xFF0E0E0E),
              child: Container(
                height: 82.h,
                width: double.infinity.w,
                color: Color(0xFF0E0E0E),
                alignment: AlignmentDirectional.bottomEnd,
                child: Text(
                  display,
                  style: TextStyle(
                    fontSize: 56,
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
            ),
            Container(
              width: double.infinity.w,
              height: 483.5.h,
              color: Color(0xFF0E0E0E),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Column(
                  children: [
                    ButtonsWidget(
                      contentB1: "AC",
                      onPressed1: onTap,
                      buttonBackgroundColor1: Color(0xFFC7C6C6),
                      buttonForgroundColor1: Color(0xFF2F3131),
                      contentB2: "+/-",
                      onPressed2: onTap,
                      buttonBackgroundColor2: Color(0xFFC7C6C6),
                      buttonForgroundColor2: Color(0xFF2F3131),
                      contentB3: "%",
                      onPressed3: onTap,
                      buttonBackgroundColor3: Color(0xFFC7C6C6),
                      buttonForgroundColor3: Color(0xFF2F3131),
                      contentB4: "÷",
                      onPressed4: onTap,
                      buttonBackgroundColor4: Color(0xFFFF9F0A),
                      buttonForgroundColor4: Color(0xFF673D00),
                    ),
                    SizedBox(height: 16.h),
                    ButtonsWidget(
                      contentB1: "7",
                      onPressed1: onTap,
                      buttonBackgroundColor1: Color(0xFF353535),
                      buttonForgroundColor1: Color(0xFFE2E2E2),
                      contentB2: "8",
                      onPressed2: onTap,
                      buttonBackgroundColor2: Color(0xFF353535),
                      buttonForgroundColor2: Color(0xFFE2E2E2),
                      contentB3: "9",
                      onPressed3: onTap,
                      buttonBackgroundColor3: Color(0xFF353535),
                      buttonForgroundColor3: Color(0xFFE2E2E2),
                      contentB4: "×",
                      onPressed4: onTap,
                      buttonBackgroundColor4: Color(0xFFFF9F0A),
                      buttonForgroundColor4: Color(0xFF673D00),
                    ),
                    SizedBox(height: 16.h),
                    ButtonsWidget(
                      contentB1: "4",
                      onPressed1: onTap,
                      buttonBackgroundColor1: Color(0xFF353535),
                      buttonForgroundColor1: Color(0xFFE2E2E2),
                      contentB2: "5",
                      onPressed2: onTap,
                      buttonBackgroundColor2: Color(0xFF353535),
                      buttonForgroundColor2: Color(0xFFE2E2E2),
                      contentB3: "6",
                      onPressed3: onTap,
                      buttonBackgroundColor3: Color(0xFF353535),
                      buttonForgroundColor3: Color(0xFFE2E2E2),
                      contentB4: "-",
                      onPressed4: onTap,
                      buttonBackgroundColor4: Color(0xFFFF9F0A),
                      buttonForgroundColor4: Color(0xFF673D00),
                    ),
                    SizedBox(height: 16.h),
                    ButtonsWidget(
                      contentB1: "1",
                      onPressed1: onTap,
                      buttonBackgroundColor1: Color(0xFF353535),
                      buttonForgroundColor1: Color(0xFFE2E2E2),
                      contentB2: "2",
                      onPressed2: onTap,
                      buttonBackgroundColor2: Color(0xFF353535),
                      buttonForgroundColor2: Color(0xFFE2E2E2),
                      contentB3: "3",
                      onPressed3: onTap,
                      buttonBackgroundColor3: Color(0xFF353535),
                      buttonForgroundColor3: Color(0xFFE2E2E2),
                      contentB4: "+",
                      onPressed4: onTap,
                      buttonBackgroundColor4: Color(0xFFFF9F0A),
                      buttonForgroundColor4: Color(0xFF673D00),
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        ElevatedButton(
                          onPressed: ()=>onTap("0"),
                          child: Text(
                            '0',
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            minimumSize: Size(171.w, 77.5.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(40.r),
                            ),
                            backgroundColor: Color(0xFF353535),
                            foregroundColor: Color(0xFFE2E2E2),
                            alignment: Alignment.centerLeft,
                          ),
                        ),
                        ElevatedButton(
                          onPressed: ()=>onTap("."),
                          child: Text(
                            ".",
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF353535),
                            foregroundColor: Color(0xFFE2E2E2),
                            minimumSize: Size(77.5.w, 77.5.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(40.r),
                            ),
                          ),
                        ),
                        ElevatedButton(
                          onPressed: ()=>onTap("="),
                          child: Text(
                            "=",
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFFF9F0A),
                            foregroundColor: Color(0xFF673D00),
                            minimumSize: Size(77.5.w, 77.5.h),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(45.r),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void onTap(String value) {
    setState(() {
      if ("0123456789".contains(value)) {
        if (display == "0") {
          display = value;
        } else {
          display += value;
        }
      } else if (value == "+" || value == "-" || value == "×" || value == "÷") {
        if(operator.isNotEmpty&&display!="0"){
          num2=double.parse(display);
          switch (operator) {
            case "+":
              num1 = num1 + num2;
              break;
            case "-":
              num1 = num1 - num2;
              break;
            case "×":
              num1 = num1 * num2;
              break;
            case "÷":
              num1 = num2 != 0 ? num1 / num2 : 0;
              break;
          }
          display = num1.toString();
          // display = num1.toString();

        } else {
          num1 = double.parse(display);
        }
        operator = value;
        display = "0";
      } else if (value == "=") {
        num2 = double.parse(display);
        switch (operator) {
          case "+":
            display = (num1 + num2).toString();
            break;
          case "-":
            display = (num1 - num2).toString();
            break;
          case "×":
            display = (num1 * num2).toString();
            break;
          case "÷":
           display = num2!=0?(num1/num2).toString() :"Undefined";
            break;
        }
        operator="";
      } else if (value == "AC") {
        display = "0";
        num1 = 0;
        num2 = 0;
        operator = "0";
      } else if (value == "+/-") {
        double num = double.parse(display);
        display = (num * -1).toString();
      } else if (value == ".") {
        if (!display.contains(".")) {
          display += ".";
        }
      }
    });
  }
}
