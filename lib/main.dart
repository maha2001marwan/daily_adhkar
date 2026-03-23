import 'package:daily_adhkar_app/app_routes.dart';
import 'package:daily_adhkar_app/app_theme.dart';
import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  runApp(const MasbahaApp());
}


class MasbahaApp extends StatelessWidget {
  const MasbahaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(390, 844), // iPhone 14 base
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'مَسْبَحَة',
        theme: AppTheme.light,
        textDirection: TextDirection.rtl,
        locale: const Locale('ar', 'SA'),
        getPages: AppRoutes.pages,
        initialRoute: AppRoutes.splash,
      ),
    );
  }
}