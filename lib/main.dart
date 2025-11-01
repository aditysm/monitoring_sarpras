import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sarpras_smeda/app/modules/public/home/views/home_view.dart';
import 'package:sarpras_smeda/app/modules/public/login/views/login_view.dart';
import 'package:sarpras_smeda/app/utils/app_colors.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/loading_splash.dart';
import 'package:window_manager/window_manager.dart';

import 'app/routes/app_pages.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id', null);

  if (AllMaterial.isDesktop) {
    await windowManager.ensureInitialized();

    windowManager.waitUntilReadyToShow(
      AllMaterial.windowOptions,
      () async {
        await windowManager.show();
        await windowManager.focus();
        await windowManager.isMaximized().then(
              (value) async => await windowManager.maximize(),
            );
      },
    );
  }

  await GetStorage.init();

  AllMaterial.themeMode.value = AllMaterial.box.read("themeMode") == "dark"
      ? ThemeMode.dark
      : ThemeMode.light;

  AllMaterial.role.value = AllMaterial.box.read("role") ?? "";

  runApp(
    Obx(
      () => GetMaterialApp(
        themeMode: AllMaterial.themeMode.value,
        debugShowCheckedModeBanner: false,
        title: "Sarpras SMKN 2 Surabaya",
        home: LoadingSplashView(
          title: "Tunggu Sebentar!",
          animationAsset: 'assets/images/loading.json',
          onCompleted: () {
            // var role = AllMaterial.role.value;
            final token = AllMaterial.box.read("token");
            if (token != null) {
              Get.offAll(() => HomeView());
            } else {
              Get.offAll(() => LoginView());
            }
          },
        ),
        getPages: AppPages.routes,
        theme: ThemeData(
          brightness: Brightness.light,
          primaryColor: AppColors.colorPrimary,
          scaffoldBackgroundColor: AppColors.colorBackgroundAlt,
          appBarTheme: AppBarTheme(
            backgroundColor: AppColors.colorBackground,
            elevation: 0,
            iconTheme: const IconThemeData(color: AppColors.colorText),
            titleTextStyle: const TextStyle(
              color: AppColors.colorText,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: AppColors.colorText),
            bodyMedium: TextStyle(color: AppColors.colorText),
          ),
          dividerColor: AppColors.colorBorder,
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.colorPrimary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          colorScheme: const ColorScheme.light(
            primary: AppColors.colorPrimary,
            surface: AppColors.colorBackground,
            onPrimary: Colors.white,
            onSurface: AppColors.colorText,
            secondary: AppColors.colorSecondary,
            error: AppColors.colorError,
          ),
        ),
        darkTheme: ThemeData(
          brightness: Brightness.dark,
          primaryColor: AppColors.colorPrimary,
          scaffoldBackgroundColor: const Color(0xFF121212),
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1E1E1E),
            elevation: 0,
            iconTheme: IconThemeData(color: Colors.white),
            titleTextStyle: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          textTheme: const TextTheme(
            bodyLarge: TextStyle(color: Colors.white),
            bodyMedium: TextStyle(color: Colors.white),
            bodySmall: TextStyle(color: Color(0xFFAAAAAA)),
          ),
          dividerColor: Color(0xFF2C2C2C),
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.colorPrimary,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          colorScheme: const ColorScheme.dark(
            primary: AppColors.colorPrimary,
            surface: Color(0xFF1E1E1E),
            onPrimary: Colors.white,
            onSurface: Colors.white,
            secondary: AppColors.colorSecondary,
            error: AppColors.colorError,
          ),
        ),
      ),
    ),
  );
}
