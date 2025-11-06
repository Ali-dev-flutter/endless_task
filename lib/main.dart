import 'package:endless_task/screens/appointment_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(440, 956),
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Task',
        home:  AppointmentScreen(),
      ),
    );
  }
}
