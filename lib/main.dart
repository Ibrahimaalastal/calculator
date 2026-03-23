import 'package:calculator/screen/calculator_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(448, 952),
builder: (context,child){
return MaterialApp(
  debugShowCheckedModeBanner: false,
  home: CalculatorScreen(),
);
},
    );
  }
}
