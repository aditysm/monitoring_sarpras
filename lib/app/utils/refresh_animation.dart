import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

class RefreshAnimationController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late AnimationController rotationController;
  var isRefreshing = false.obs;

  @override
  void onInit() {
    rotationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 760),
    );
    super.onInit();
  }

  Future<void> runRefresh(Future<void> Function() onRefresh) async {
    if (isRefreshing.value) return;
    isRefreshing.value = true;
    rotationController.repeat();

    await onRefresh();

    rotationController.stop();
    rotationController.reset();
    isRefreshing.value = false;
  }
}
