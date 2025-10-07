import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hms/apihelper/dependencies/dependencies.dart' as dep;
import 'package:hms/binding/splash_binding.dart';
import 'package:hms/core/routes/get_pages.dart';
import 'package:hms/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  await GetStorage.init('loginData');
  await GetStorage.init('profileData');
  await GetStorage.init('teacherProfileData');
  await GetStorage.init('onboardingVal');
  await GetStorage.init('loginTime');
  await GetStorage.init('baseUrl');
  await ScreenUtil.ensureScreenSize();
  dep.init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812), // iPhone X design size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.portraitDown,
        ]);
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          initialRoute: PageRoutes.INITIAL,
          initialBinding: SplashBinding(),
          getPages: PageRoutes.routes,
          theme: AppTheme.lightTheme,
          themeMode: ThemeMode.light,
        );
      },
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title, style: TextStyle(fontSize: 18.sp)),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(Icons.local_hospital, size: 80.sp, color: Colors.blue),
            SizedBox(height: 20.h),
            Text(
              'Welcome to HMS',
              style: TextStyle(
                fontSize: 24.sp,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              'Hospital Management System',
              style: TextStyle(fontSize: 16.sp, color: Colors.grey[600]),
            ),
            SizedBox(height: 40.h),
            ElevatedButton(
              onPressed: () {
                Get.snackbar(
                  'HMS',
                  'Welcome to Hospital Management System!',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.blue,
                  colorText: Colors.white,
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 15.h),
              ),
              child: Text('Get Started', style: TextStyle(fontSize: 16.sp)),
            ),
          ],
        ),
      ),
    );
  }
}
