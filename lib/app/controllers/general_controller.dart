import 'package:get/get.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/modules/public/login/views/login_view.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/toast_dialog.dart';

class GeneralController extends GetxController {
  static Future<void> logout({bool autoLogout = false}) async {
    // if (AllMaterial.idAdmin.value != 0) {
    // }

    AllMaterial.cusDialogValidasi(
      title: "Logout",
      subtitle: "Anda akan keluar dari Akun saat ini. Lanjutkan?",
      onConfirm: () async {
        await Future.delayed(const Duration(milliseconds: 400));
        Get.back();

        // await HttpService.request(
        //   url: ApiUrl.urlPostLogout,
        //   isLogin: true,
        //   type: RequestType.post,
        //   showLoading: true,
        //   loadingMessage: "Mencoba Logout...",
        //   successMessage: "Logout Berhasil!",
        //   errorMessage: "Logout Gagal!",
        //   onError: (error) {
        //     ToastService.show(HttpService.getErrorMessageFromException(error));
        //     print("Logout Error: $error");
        //   },
        //   onStatus: (statusCode) async {
        //     if (statusCode == 200) {
        //       Get.offAll(() => LoginView());
        //       await Future.delayed(const Duration(milliseconds: 400));
        //       await clearSession();
        //       print("Logout status code: $statusCode");
        //     }
        //   },
        // );
        await AllMaterial.box.erase();
        AllMaterial.role.value = "";
        Get.offAll(() => LoginView());
        HomeController.selectedIndex.value = 0;
        HomeController.changePage(0);
        ToastService.show("Logout berhasil!");
      },
      onCancel: () => Get.back(),
    );
  }
}
