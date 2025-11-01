import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:intl/intl.dart';
import 'package:sarpras_smeda/app/utils/app_colors.dart';
import 'package:window_manager/window_manager.dart';

abstract class AllMaterial {
  static var box = GetStorage();

  static var role = "".obs;
  static Rx<ThemeMode> themeMode = ThemeMode.system.obs;

  static WindowOptions windowOptions = WindowOptions(
    title: 'Sarpras SMKN 2 Surabaya',
    minimumSize: Size(600, 800),
    center: true,
  );

  static bool isEmailValid(String email) {
    return RegExp(r"^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$").hasMatch(email);
  }

  static bool get isDesktop {
    if (kIsWeb) return false;
    return Platform.isWindows || Platform.isLinux || Platform.isMacOS;
  }

  static bool get isAdmin {
    if (AllMaterial.role.contains("admin")) {
      return true;
    } else {
      return false;
    }
  }

  static bool get isPetugas {
    if (AllMaterial.role.contains("petugas")) {
      return true;
    } else {
      return false;
    }
  }

  static bool get isGuru {
    if (AllMaterial.role.contains("guru")) {
      return true;
    } else {
      return false;
    }
  }

  static void openDetailDialog<T>({
    required BuildContext context,
    required int index,
    required List<String> columns,
    required List<Widget> Function(T row, int index) buildRowCells,
    required T row,
    required RxInt currentPage,
    bool showAction = true,
    String? title,
    void Function()? onEdit,
    void Function()? onDelete,
  }) {
    final rowNumber = ((currentPage.value - 1) * 10) + (index + 1);
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        title ?? 'Detail Data #$rowNumber',
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      if (!AllMaterial.isDesktop)
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: Icon(Icons.clear),
                        ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  ...List.generate(columns.length, (i) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${columns[i]} : ',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: SelectionArea(
                              child: buildRowCells(row, index)[i],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 16),
                  AllMaterial.isDesktop
                      ? Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Tutup'),
                          ),
                        )
                      : showAction
                          ? Row(
                              children: [
                                TextButton.icon(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    onEdit?.call();
                                  },
                                  icon: Icon(
                                    Icons.edit,
                                  ),
                                  label: Text(
                                    'Edit',
                                  ),
                                ),
                                TextButton.icon(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    onDelete?.call();
                                  },
                                  style: TextButton.styleFrom(),
                                  icon: Icon(
                                    Icons.delete,
                                    color: Colors.red,
                                  ),
                                  label: const Text(
                                    'Hapus',
                                    style: TextStyle(
                                      color: Colors.red,
                                    ),
                                  ),
                                ),
                              ],
                            )
                          : SizedBox.shrink(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static void cusDialogValidasi({
    required VoidCallback? onConfirm,
    required String? title,
    required String? subtitle,
    required VoidCallback? onCancel,
  }) {
    Get.dialog(
      Dialog(
        backgroundColor: Get.isDarkMode ? Colors.grey[900] : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: KeyboardListener(
            focusNode: FocusNode()..requestFocus(),
            autofocus: true,
            onKeyEvent: (event) {
              if (event is KeyDownEvent &&
                  event.logicalKey == LogicalKeyboardKey.enter) {
                onConfirm?.call();
              }
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "$title",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Get.isDarkMode ? Colors.white : Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "$subtitle",
                    style: TextStyle(
                      fontSize: 15,
                      color:
                          Get.isDarkMode ? Colors.grey[300] : Colors.grey[800],
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButton(
                        onPressed: onCancel,
                        child: const Text(
                          "BATAL",
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: onConfirm,
                        autofocus: true,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.colorPrimary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 16,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text(
                          "LANJUT",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  static void openFilterDialog({
    required BuildContext context,
    required List<Widget> items,
    void Function()? onApply,
    void Function()? onReset,
    String? title,
  }) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 380),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Filter $title",
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      TextButton(
                        child: Text("Reset"),
                        onPressed: () {
                          Navigator.pop(context);
                          onReset?.call();
                        },
                      ),
                    ],
                  ),
                  SizedBox(height: 32),
                  ...items,
                  SizedBox(height: 32),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      fixedSize:
                          Size(Get.width, context.theme.buttonTheme.height + 5),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                      onApply?.call();
                    },
                    child: const Text('Terapkan Filter'),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

extension TanggalIndonesia on String {
  String get toTanggalIndonesia {
    if (isEmpty) return '-';
    final date = DateTime.tryParse(this);
    if (date == null) return '-';
    return date.toTanggalIndonesia;
  }
}

extension TanggalIndonesiaDateTime on DateTime {
  String get toTanggalIndonesia {
    final formatter = DateFormat('d MMMM yyyy', 'id_ID');
    return formatter.format(this);
  }
}
