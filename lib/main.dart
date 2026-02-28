import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'features/daraz/presentation/screen/daraz_home_screen.dart';
import 'features/daraz/presentation/screen/login_screen.dart';
import 'gen/colors.gen.dart';
import 'gen/fonts.gen.dart';
import 'helpers/all_routes.dart';
import 'helpers/navigation_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const DarazApp());
}

class DarazApp extends StatelessWidget {
  const DarazApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'Zavisoft App',
          debugShowCheckedModeBanner: false,
          navigatorKey: NavigationService.navigatorKey,
          theme: ThemeData(
            useMaterial3: true,
            scaffoldBackgroundColor: AppColors.scaffoldColor,
            fontFamily: FontFamily.dMSans,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.c3A1222,
            ),
          ),
          initialRoute: Routes.loginScreen,
          routes: {
            Routes.loginScreen: (_) => const LoginScreen(),
            Routes.darazHomeScreen: (_) => const DarazHomeScreen(),
          },
        );
      },
    );
  }
}
