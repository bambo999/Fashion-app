import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lumiere_fashion_app/core/routes/app_router.dart';
import 'package:lumiere_fashion_app/core/strings/app_strings.dart';
import 'package:lumiere_fashion_app/core/theme/app_colors.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]).then((_) {
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.scaffoldBlack,
        colorScheme: const ColorScheme.dark(
          primary: AppColors.white,
          surface: AppColors.black,
        ),
      ),
      initialRoute: RoutePaths.welcome,
      onGenerateRoute: AppRouter.generateRoute,
    );
  }
}
