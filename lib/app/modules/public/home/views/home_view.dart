// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:get/get.dart';
import 'package:sarpras_smeda/app/controllers/general_controller.dart';
import 'package:sarpras_smeda/app/utils/app_colors.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/refresh_animation.dart';

import '../controllers/home_controller.dart';

final refreshCtrl = Get.put(RefreshAnimationController());
final controller = Get.put(HomeController());

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    final isLargeScreen = MediaQuery.of(context).size.width >= 1024;

    HomeController.isLarge.value = isLargeScreen;
    // final notifController = Get.put(NotifOverlayController());
    final focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!focusNode.hasFocus) {
        focusNode.requestFocus();
      }
    });
    // final GlobalKey bellKey = GlobalKey();
    final digitKeys = AllMaterial.isPetugas
        ? [
            LogicalKeyboardKey.digit1,
            LogicalKeyboardKey.digit2,
            LogicalKeyboardKey.digit3,
            LogicalKeyboardKey.digit4,
            LogicalKeyboardKey.digit5,
            LogicalKeyboardKey.digit6,
          ]
        : AllMaterial.isGuru
            ? [
                LogicalKeyboardKey.digit1,
                LogicalKeyboardKey.digit2,
                LogicalKeyboardKey.digit3,
                LogicalKeyboardKey.digit4,
              ]
            : [
                LogicalKeyboardKey.digit1,
                LogicalKeyboardKey.digit2,
                LogicalKeyboardKey.digit3,
                LogicalKeyboardKey.digit4,
                LogicalKeyboardKey.digit5,
                LogicalKeyboardKey.digit6,
                LogicalKeyboardKey.digit7,
                LogicalKeyboardKey.digit8,
                LogicalKeyboardKey.digit9,
                LogicalKeyboardKey.digit0,
                LogicalKeyboardKey.minus,
              ];

    return WillPopScope(
      onWillPop: () {
        if (HomeController.selectedIndex.value != 0) {
          HomeController.selectedIndex.value = 0;
          HomeController.changePage(0);
          return Future.value(false);
        } else {
          return Future.value(false);
        }
      },
      child: Scaffold(
        drawer: Drawer(
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(0))),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: Get.mediaQuery.padding.top),
              Obx(
                () => InkWell(
                  onTap: HomeController.isOpenInput.value
                      ? null
                      : () {
                          HomeController.changePage(0);
                          HomeController.selectedIndex.value = 0;
                        },
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        SizedBox(
                          height: 32,
                          child: Image.asset(
                            "assets/icons/logo.png",
                            gaplessPlayback: true,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'Sarpras Smekda',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                            color: Theme.of(context).textTheme.bodyLarge?.color,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Divider(
                height: 1,
                color: Theme.of(context).dividerColor,
              ),
              const SizedBox(height: 16),
              Obx(
                () => HomeController.isOpenInput.value
                    ? SizedBox.shrink()
                    : Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                        ),
                        child: Text(
                          "Menu",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).textTheme.bodySmall?.color,
                          ),
                        ),
                      ),
              ),
              const SizedBox(height: 8),
              Obx(
                () => HomeController.isOpenInput.value
                    ? SizedBox.shrink()
                    : Expanded(
                        child: Obx(() => ListView(
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              children: [
                                ...List.generate(controller.menuItems.length,
                                    (index) {
                                  return _NavItem(
                                    icon: controller.menuItems[index]['icon']
                                        as IconData,
                                    iconSelected: controller.menuItems[index]
                                        ['iconSelected'] as IconData,
                                    label: controller.menuItems[index]['label']
                                        as String,
                                    selected:
                                        HomeController.selectedIndex.value ==
                                            index,
                                    isLargeScreen: isLargeScreen,
                                    onTap: () =>
                                        HomeController.changePage(index),
                                  );
                                }),
                                const SizedBox(height: 8),
                                if (!AllMaterial.isGuru)
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 16, vertical: 8),
                                    child: Text(
                                      "Master Data",
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.color,
                                      ),
                                    ),
                                  ),
                                ...List.generate(controller.masterItems.length,
                                    (i) {
                                  final index = controller.menuItems.length + i;
                                  return _NavItem(
                                    icon: controller.masterItems[i]['icon']
                                        as IconData,
                                    iconSelected: controller.masterItems[i]
                                        ['iconSelected'] as IconData,
                                    label: controller.masterItems[i]['label']
                                        as String,
                                    selected:
                                        HomeController.selectedIndex.value ==
                                            index,
                                    isLargeScreen: isLargeScreen,
                                    onTap: () =>
                                        HomeController.changePage(index),
                                  );
                                }),
                                const SizedBox(height: 8),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  child: Text(
                                    "Laporan",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.color,
                                    ),
                                  ),
                                ),
                                ...List.generate(controller.laporanItems.length,
                                    (i) {
                                  final index = controller.menuItems.length +
                                      controller.masterItems.length +
                                      i;
                                  return _NavItem(
                                    icon: controller.laporanItems[i]['icon']
                                        as IconData,
                                    iconSelected: controller.laporanItems[i]
                                        ['iconSelected'] as IconData,
                                    label: controller.laporanItems[i]['label']
                                        as String,
                                    selected:
                                        HomeController.selectedIndex.value ==
                                            index,
                                    isLargeScreen: isLargeScreen,
                                    onTap: () =>
                                        HomeController.changePage(index),
                                  );
                                }),
                              ],
                            )),
                      ),
              ),
              Obx(
                () => HomeController.isOpenInput.value
                    ? SizedBox.shrink()
                    : Column(
                        children: [
                          Divider(
                            height: 32,
                            color: Theme.of(context).dividerColor,
                          ),
                          Obx(() => Column(
                                children: List.generate(
                                    controller.bottomItems.length, (i) {
                                  final index = controller.menuItems.length +
                                      controller.masterItems.length +
                                      controller.laporanItems.length +
                                      i;
                                  return _NavItem(
                                    icon: controller.bottomItems[i]['icon']
                                        as IconData,
                                    iconSelected: controller.bottomItems[i]
                                        ['iconSelected'] as IconData,
                                    label: controller.bottomItems[i]['label']
                                        as String,
                                    selected:
                                        HomeController.selectedIndex.value ==
                                            index,
                                    isLargeScreen: isLargeScreen,
                                    onTap: () {
                                      if (controller.bottomItems[i]['label'] ==
                                          'Logout') {
                                        GeneralController.logout();
                                      } else {
                                        HomeController.changePage(index);
                                      }
                                    },
                                  );
                                }),
                              )),
                          const SizedBox(height: 16),
                        ],
                      ),
              ),
            ],
          ),
        ),
        appBar: (AllMaterial.isDesktop)
            ? null
            : AppBar(
                toolbarHeight: kToolbarHeight + 30,
                backgroundColor: Theme.of(context).colorScheme.surface,
                surfaceTintColor: Theme.of(context).colorScheme.surface,
                centerTitle: true,
                title: Container(
                  color: Theme.of(context).colorScheme.surface,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Obx(
                                  () {
                                    var title =
                                        HomeController.currentTitle.value;
                                    return Text(
                                      title,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.color,
                                      ),
                                    );
                                  },
                                ),
                                Obx(
                                  () {
                                    if (AllMaterial.isAdmin &&
                                        HomeController.selectedIndex.value >
                                            9) {
                                      return SizedBox.shrink();
                                    }

                                    if (AllMaterial.isPetugas &&
                                        HomeController.selectedIndex.value >
                                            8) {
                                      return SizedBox.shrink();
                                    }

                                    if (AllMaterial.isGuru &&
                                        HomeController.selectedIndex.value >
                                            1) {
                                      return SizedBox.shrink();
                                    }

                                    return KeyboardListener(
                                      focusNode: FocusNode(),
                                      autofocus: true,
                                      onKeyEvent: (event) {
                                        if (event is KeyDownEvent) {
                                          final isCtrlPressed = event
                                                      .logicalKey ==
                                                  LogicalKeyboardKey
                                                      .controlLeft ||
                                              event.logicalKey ==
                                                  LogicalKeyboardKey
                                                      .controlRight ||
                                              HardwareKeyboard
                                                  .instance.logicalKeysPressed
                                                  .contains(
                                                LogicalKeyboardKey.controlLeft,
                                              ) ||
                                              HardwareKeyboard
                                                  .instance.logicalKeysPressed
                                                  .contains(
                                                LogicalKeyboardKey.controlRight,
                                              );
                                          final isRPressed = event.logicalKey ==
                                              LogicalKeyboardKey.keyR;

                                          if (isCtrlPressed && isRPressed) {
                                            refreshCtrl.runRefresh(() async {
                                              await HomeController.onRefresh();
                                            });
                                          }
                                        }
                                      },
                                      child: AnimatedBuilder(
                                        animation:
                                            refreshCtrl.rotationController,
                                        builder: (context, child) {
                                          return RotationTransition(
                                            turns: refreshCtrl
                                                .rotationController
                                                .drive(Tween(
                                                    begin: 0.0, end: 1.0)),
                                            child: child,
                                          );
                                        },
                                        child: IconButton(
                                          onPressed: () {
                                            refreshCtrl.runRefresh(() async {
                                              await HomeController.onRefresh();
                                            });
                                          },
                                          icon: Icon(Icons.refresh, size: 20),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                            Obx(
                              () => Text(
                                controller.currentSubtitle.value,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall
                                    ?.copyWith(
                                      color: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.color
                                          ?.withOpacity(0.7),
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
        body: RawKeyboardListener(
          focusNode: focusNode,
          onKey: (RawKeyEvent event) {
            if (HomeController.isOpenInput.value) {
              return;
            }
            final isCtrlPressed = event.isControlPressed;
            if (event is RawKeyDownEvent) {
              if (isCtrlPressed) {
                for (var i = 0; i < digitKeys.length; i++) {
                  if (event.logicalKey == digitKeys[i]) {
                    if (i < controller.totalPageCount) {
                      HomeController.changePage(i);
                      HomeController.selectedIndex.value = i;
                    }
                  }
                }
              }
            }
            if (isCtrlPressed && event.logicalKey == LogicalKeyboardKey.keyR) {
              refreshCtrl.runRefresh(() async {
                HomeController.onRefresh();
              });
            }
            // if (!HomeController.isOpenInput.value) {
            //   if (event is RawKeyDownEvent &&
            //       event.logicalKey == LogicalKeyboardKey.escape) {
            //     controller.onEscPressed();
            //   }
            // }
          },
          child: Stack(
            children: [
              Row(
                children: [
                  if (AllMaterial.isDesktop)
                    Container(
                      width: isLargeScreen ? 240 : 72,
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.surface,
                        border: Border(
                          right: BorderSide(
                            color: Theme.of(context).dividerColor,
                          ),
                        ),
                      ),
                      child: SafeArea(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Obx(
                              () => InkWell(
                                onTap: HomeController.isOpenInput.value
                                    ? null
                                    : () {
                                        HomeController.changePage(0);
                                        HomeController.selectedIndex.value = 0;
                                      },
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: isLargeScreen
                                      ? Row(
                                          children: [
                                            SizedBox(
                                              height: 32,
                                              child: Image.asset(
                                                "assets/icons/logo.png",
                                                gaplessPlayback: true,
                                              ),
                                            ),
                                            const SizedBox(width: 8),
                                            Text(
                                              'Sarpras Smekda',
                                              style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 18,
                                                color: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.color,
                                              ),
                                            ),
                                          ],
                                        )
                                      : Center(
                                          child: SizedBox(
                                            height: 32,
                                            child: Image.asset(
                                                "assets/icons/logo.png"),
                                          ),
                                        ),
                                ),
                              ),
                            ),
                            Divider(
                              height: 1,
                              color: Theme.of(context).dividerColor,
                            ),
                            const SizedBox(height: 16),
                            if (isLargeScreen)
                              Obx(
                                () => HomeController.isOpenInput.value
                                    ? SizedBox.shrink()
                                    : Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 16,
                                        ),
                                        child: Text(
                                          "Menu",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.color,
                                          ),
                                        ),
                                      ),
                              ),
                            const SizedBox(height: 8),
                            Obx(
                              () => HomeController.isOpenInput.value
                                  ? SizedBox.shrink()
                                  : Expanded(
                                      child: Obx(() => ListView(
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 4),
                                            children: [
                                              ...List.generate(
                                                  controller.menuItems.length,
                                                  (index) {
                                                return _NavItem(
                                                  icon: controller
                                                          .menuItems[index]
                                                      ['icon'] as IconData,
                                                  iconSelected: controller
                                                              .menuItems[index]
                                                          ['iconSelected']
                                                      as IconData,
                                                  label: controller
                                                          .menuItems[index]
                                                      ['label'] as String,
                                                  selected: HomeController
                                                          .selectedIndex
                                                          .value ==
                                                      index,
                                                  isLargeScreen: isLargeScreen,
                                                  onTap: () =>
                                                      HomeController.changePage(
                                                          index),
                                                );
                                              }),
                                              if (isLargeScreen)
                                                const SizedBox(height: 8),
                                              if (isLargeScreen)
                                                if (!AllMaterial.isGuru)
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 16,
                                                        vertical: 8),
                                                    child: Text(
                                                      "Master Data",
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Theme.of(context)
                                                            .textTheme
                                                            .bodySmall
                                                            ?.color,
                                                      ),
                                                    ),
                                                  ),
                                              ...List.generate(
                                                  controller.masterItems.length,
                                                  (i) {
                                                final index = controller
                                                        .menuItems.length +
                                                    i;
                                                return _NavItem(
                                                  icon:
                                                      controller.masterItems[i]
                                                          ['icon'] as IconData,
                                                  iconSelected:
                                                      controller.masterItems[i]
                                                              ['iconSelected']
                                                          as IconData,
                                                  label:
                                                      controller.masterItems[i]
                                                          ['label'] as String,
                                                  selected: HomeController
                                                          .selectedIndex
                                                          .value ==
                                                      index,
                                                  isLargeScreen: isLargeScreen,
                                                  onTap: () =>
                                                      HomeController.changePage(
                                                          index),
                                                );
                                              }),
                                              if (isLargeScreen)
                                                const SizedBox(height: 8),
                                              if (isLargeScreen)
                                                if (controller
                                                    .laporanItems.isNotEmpty)
                                                  Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 16,
                                                        vertical: 8),
                                                    child: Text(
                                                      "Laporan",
                                                      style: TextStyle(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        color: Theme.of(context)
                                                            .textTheme
                                                            .bodySmall
                                                            ?.color,
                                                      ),
                                                    ),
                                                  ),
                                              ...List.generate(
                                                  controller.laporanItems
                                                      .length, (i) {
                                                final index = controller
                                                        .menuItems.length +
                                                    controller
                                                        .masterItems.length +
                                                    i;
                                                return _NavItem(
                                                  icon:
                                                      controller.laporanItems[i]
                                                          ['icon'] as IconData,
                                                  iconSelected:
                                                      controller.laporanItems[i]
                                                              ['iconSelected']
                                                          as IconData,
                                                  label:
                                                      controller.laporanItems[i]
                                                          ['label'] as String,
                                                  selected: HomeController
                                                          .selectedIndex
                                                          .value ==
                                                      index,
                                                  isLargeScreen: isLargeScreen,
                                                  onTap: () =>
                                                      HomeController.changePage(
                                                          index),
                                                );
                                              }),
                                            ],
                                          )),
                                    ),
                            ),
                            Obx(
                              () => HomeController.isOpenInput.value
                                  ? SizedBox.shrink()
                                  : Column(
                                      children: [
                                        Divider(
                                          height: 32,
                                          color: Theme.of(context).dividerColor,
                                        ),
                                        Obx(() => Column(
                                              children: List.generate(
                                                  controller.bottomItems.length,
                                                  (i) {
                                                final index = controller
                                                        .menuItems.length +
                                                    controller
                                                        .masterItems.length +
                                                    controller
                                                        .laporanItems.length +
                                                    i;
                                                return _NavItem(
                                                  icon:
                                                      controller.bottomItems[i]
                                                          ['icon'] as IconData,
                                                  iconSelected:
                                                      controller.bottomItems[i]
                                                              ['iconSelected']
                                                          as IconData,
                                                  label:
                                                      controller.bottomItems[i]
                                                          ['label'] as String,
                                                  selected: HomeController
                                                          .selectedIndex
                                                          .value ==
                                                      index,
                                                  isLargeScreen: isLargeScreen,
                                                  onTap: () {
                                                    if (controller
                                                                .bottomItems[i]
                                                            ['label'] ==
                                                        'Logout') {
                                                      GeneralController
                                                          .logout();
                                                    } else {
                                                      HomeController.changePage(
                                                          index);
                                                    }
                                                  },
                                                );
                                              }),
                                            )),
                                        const SizedBox(height: 16),
                                      ],
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  Expanded(
                    child: Column(
                      children: [
                        if (AllMaterial.isDesktop)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 20),
                            color: Theme.of(context).colorScheme.surface,
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Obx(
                                            () => Text(
                                              HomeController.currentTitle.value,
                                              style: TextStyle(
                                                fontSize: 20,
                                                fontWeight: FontWeight.bold,
                                                color: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.color,
                                              ),
                                            ),
                                          ),
                                          Obx(
                                            () {
                                              if (AllMaterial.isAdmin &&
                                                  HomeController
                                                          .selectedIndex.value >
                                                      11) {
                                                return SizedBox.shrink();
                                              }

                                              if (AllMaterial.isGuru &&
                                                  HomeController
                                                          .selectedIndex.value >
                                                      4) {
                                                return SizedBox.shrink();
                                              }

                                              if (AllMaterial.isPetugas &&
                                                  HomeController
                                                          .selectedIndex.value >
                                                      5) {
                                                return SizedBox.shrink();
                                              }

                                              return KeyboardListener(
                                                focusNode: FocusNode(),
                                                autofocus: true,
                                                onKeyEvent: (event) {
                                                  if (event is KeyDownEvent) {
                                                    final isCtrlPressed = event
                                                                .logicalKey ==
                                                            LogicalKeyboardKey
                                                                .controlLeft ||
                                                        event.logicalKey ==
                                                            LogicalKeyboardKey
                                                                .controlRight ||
                                                        HardwareKeyboard
                                                            .instance
                                                            .logicalKeysPressed
                                                            .contains(
                                                          LogicalKeyboardKey
                                                              .controlLeft,
                                                        ) ||
                                                        HardwareKeyboard
                                                            .instance
                                                            .logicalKeysPressed
                                                            .contains(
                                                          LogicalKeyboardKey
                                                              .controlRight,
                                                        );
                                                    final isRPressed = event
                                                            .logicalKey ==
                                                        LogicalKeyboardKey.keyR;

                                                    if (isCtrlPressed &&
                                                        isRPressed) {
                                                      refreshCtrl
                                                          .runRefresh(() async {
                                                        await HomeController
                                                            .onRefresh();
                                                      });
                                                    }
                                                  }
                                                },
                                                child: AnimatedBuilder(
                                                  animation: refreshCtrl
                                                      .rotationController,
                                                  builder: (context, child) {
                                                    return RotationTransition(
                                                      turns: refreshCtrl
                                                          .rotationController
                                                          .drive(Tween(
                                                              begin: 0.0,
                                                              end: 1.0)),
                                                      child: child,
                                                    );
                                                  },
                                                  child: IconButton(
                                                    onPressed: () {
                                                      refreshCtrl
                                                          .runRefresh(() async {
                                                        await HomeController
                                                            .onRefresh();
                                                      });
                                                    },
                                                    icon: Icon(Icons.refresh,
                                                        size: 20),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Obx(
                                        () => Text(
                                          controller.currentSubtitle.value,
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                color: Theme.of(context)
                                                    .textTheme
                                                    .bodySmall
                                                    ?.color
                                                    ?.withOpacity(0.7),
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                const SizedBox(width: 16),
                                // IconButton(
                                //   key: bellKey,
                                //   onPressed: () {
                                //     if (notifController.overlayEntry == null) {
                                //       notifController.show(context, bellKey);
                                //     } else {
                                //       notifController.hide();
                                //     }
                                //   },
                                //   icon: Stack(
                                //     children: [
                                //       const Icon(Icons.notifications, size: 28),
                                //       Positioned(
                                //         right: 0,
                                //         top: 0,
                                //         child: Container(
                                //           padding: const EdgeInsets.all(4),
                                //           decoration: const BoxDecoration(
                                //             color: Colors.red,
                                //             shape: BoxShape.circle,
                                //           ),
                                //           child: Text(
                                //             '${controller.unreadNotificationCount}',
                                //             style: const TextStyle(
                                //               fontSize: 10,
                                //               color: Colors.white,
                                //               fontWeight: FontWeight.bold,
                                //             ),
                                //           ),
                                //         ),
                                //       ),
                                //     ],
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                        Divider(
                            height: 1, color: Theme.of(context).dividerColor),
                        Expanded(
                          child: Obx(() => controller.currentPage),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData iconSelected;
  final String label;
  final bool selected;
  final bool isLargeScreen;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.iconSelected,
    required this.label,
    required this.selected,
    required this.isLargeScreen,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final iconWidget = Icon(
      selected ? iconSelected : icon,
      color: selected ? Colors.white : Theme.of(context).iconTheme.color,
    );

    final textWidget = Text(
      label,
      style: TextStyle(
        color: selected
            ? Colors.white
            : Theme.of(context).textTheme.bodyLarge?.color,
        fontWeight: selected ? FontWeight.bold : FontWeight.w500,
      ),
    );

    final content = Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: isLargeScreen && AllMaterial.isDesktop
          ? Row(
              children: [
                const SizedBox(width: 12),
                iconWidget,
                const SizedBox(width: 12),
                Expanded(child: textWidget),
              ],
            )
          : !isLargeScreen && !AllMaterial.isDesktop
              ? Row(
                  children: [
                    const SizedBox(width: 12),
                    iconWidget,
                    const SizedBox(width: 12),
                    Expanded(child: textWidget),
                  ],
                )
              : Center(child: iconWidget),
    );

    return Tooltip(
      message: isLargeScreen ? "" : label,
      waitDuration: const Duration(milliseconds: 500),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: selected ? AppColors.colorPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(8),
            splashColor: Colors.white.withOpacity(0.2),
            highlightColor: Colors.white.withOpacity(0.1),
            child: content,
          ),
        ),
      ),
    );
  }
}
