import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/modules/public/home/views/home_view.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/toast_dialog.dart';

class LoginController extends GetxController {
  final isLoading = false.obs;
  final emailC = TextEditingController();
  final emailF = FocusNode();
  final passwordC = TextEditingController();
  final passwordF = FocusNode();
  final showPassword = false.obs;

  final emailError = "".obs;
  final passwordError = "".obs;
  final allError = "".obs;

  void togglePasswordVisibility() {
    showPassword.value = !showPassword.value;
  }

  @override
  void onInit() {
    emailC.addListener(() {
      if (emailC.text.isNotEmpty) {
        emailError.value = '';
        allError.value = '';
      }
    });
    passwordC.addListener(() {
      if (passwordC.text.isNotEmpty) {
        passwordError.value = '';
        allError.value = '';
      }
    });
    super.onInit();
  }

  bool _validateForm() {
    bool isValid = true;

    if (emailC.text.trim().isEmpty) {
      emailError.value = "Email tidak boleh kosong!";
      emailF.requestFocus();
      isValid = false;
    }

    if (!AllMaterial.isEmailValid(emailC.text.trim())) {
      emailError.value = "Email tidak valid!";
      emailF.requestFocus();
      isValid = false;
    }

    if (passwordC.text.trim().isEmpty) {
      passwordError.value = "Password tidak boleh kosong";
      passwordF.requestFocus();
      isValid = false;
    }

    if (passwordC.text.trim().length < 8) {
      passwordError.value = "Password minimal 8 karakter";
      passwordF.requestFocus();
      isValid = false;
    }

    if (!isValid) {
      Future.delayed(Duration(milliseconds: 300));
      allError.value = "Periksa kembali input Anda.";
      emailF.requestFocus();
    }

    return isValid;
  }

  // Future<void> login() async {
  //   if (!_validateForm()) {
  //     return;
  //   }
  //   isLoading.value = true;
  //   final data = await HttpService.request(
  //     url: ApiUrl.urlPostLogin,
  //     isLogin: true,
  //     type: RequestType.post,
  //     body: {
  //       "email": emailC.text.trim(),
  //       "password": passwordC.text,
  //     },
  //     showLoading: true,
  //     loadingMessage: "Mencoba Login...",
  //     successMessage: "Login Berhasil",
  //     errorMessage: "Login Gagal",
  //     onError: (error) {
  //       allError.value = error.toString();
  //       print("eakkk: $error");
  //       isLoading.value = false;
  //     },
  //     onStuck: (stuck) async {
  //       isLoading.value = false;
  //       await Future.delayed(Durations.medium2);
  //       if (stuck is Map<String, String>) {
  //         emailError.value = stuck['email'] ?? '';
  //         passwordError.value = stuck['password'] ?? '';
  //         allError.value = "Periksa input yang salah!";
  //       } else if (stuck is Map && stuck.containsKey('message')) {
  //         allError.value = stuck['message'].toString();
  //       } else {
  //         allError.value = "Terjadi kesalahan";
  //       }
  //     },
  //   );

  //   print("data: $data");

  //   if (data != null &&
  //       data is Map &&
  //       data.containsKey("access_token") &&
  //       data.containsKey("refresh_token")) {
  //     AllMaterial.box.write("token", data["access_token"] ?? "");
  //     AllMaterial.box.write("refreshToken", data["refresh_token"] ?? "");
  //     AllMaterial.box.write("role", data["role"].toString().toLowerCase());
  //     AllMaterial.token.value = data["access_token"] ?? "";
  //     AllMaterial.role.value = data["role"].toString().toLowerCase();
  //     AllMaterial.refreshToken.value = data["refresh_token"] ?? "";
  //     PengaturanController.toggleTheme(ThemeMode.system != ThemeMode.dark);
  //     print(data["role"].toString().toLowerCase());
  //     ToastService.show("Login berhasil. Selamat Datang!");
  //     Get.offAll(() => HomeView());
  //     await Future.delayed(Durations.medium3);
  //     emailC.clear();
  //     passwordC.clear();
  //   } else {
  //     if (data is Map && data.containsKey("message")) {
  //       ToastService.show(data["message"]);
  //     } else {
  //       ToastService.show("Login gagal, silakan periksa kembali");
  //     }
  //   }
  //   isLoading.value = false;
  // }

  Future<void> login() async {
    isLoading.value = true;
    if (!_validateForm()) {
      isLoading.value = false;
      return;
    }
    await Future.delayed(Duration(seconds: 2));

    if (emailC.text.trim() == "admin@gmail.com" &&
        passwordC.text.trim() == "admin123") {
      AllMaterial.role.value = "admin";
      AllMaterial.box.write("role", "admin");
      isLoading.value = false;
      ToastService.show("Login berhasil. Selamat Datang!");
      Get.offAll(() => HomeView());
      emailC.clear();
      passwordC.clear();
    } else if (emailC.text.trim() == "petugas@gmail.com" &&
        passwordC.text.trim() == "petugas123") {
      AllMaterial.role.value = "petugas";
      AllMaterial.box.write("role", "petugas");
      isLoading.value = false;
      ToastService.show("Login berhasil. Selamat Datang!");
      Get.offAll(() => HomeView());
      emailC.clear();
      passwordC.clear();
    } else if (emailC.text.trim() == "guru@gmail.com" &&
        passwordC.text.trim() == "guruu123") {
      AllMaterial.role.value = "guru";
      AllMaterial.box.write("role", "guru");
      isLoading.value = false;
      ToastService.show("Login berhasil. Selamat Datang!");
      Get.offAll(() => HomeView());
      emailC.clear();
      passwordC.clear();
    } else {
      emailF.requestFocus();
      allError.value = "Periksa kembali input Anda.";
      ToastService.show("Email atau password salah!");
    }
    isLoading.value = false;
    AllMaterial.box.write("token", "ada");
    HomeController.selectedIndex.value = 0;
    HomeController.changePage(0);
  }

  void forgotPassword() {}
}
