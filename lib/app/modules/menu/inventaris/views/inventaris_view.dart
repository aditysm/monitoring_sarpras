import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sarpras_smeda/app/data/models/filter_item_model.dart';
import 'package:sarpras_smeda/app/data/models/item_model.dart';
import 'package:sarpras_smeda/app/modules/menu/Inventaris/controllers/Inventaris_controller.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/master_table.dart';
import 'package:sarpras_smeda/app/utils/status_badge.dart';
import 'package:sarpras_smeda/app/utils/upload_placeholder.dart';

final controller = Get.put(InventarisController());

class InventarisView extends GetView<InventarisController> {
  const InventarisView({super.key});
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final tabs = [
        'Semua',
        'Tersedia',
        'Dipinjam',
        'Maintenance',
        'Dihapus',
      ].obs;
      final isSmall = MediaQuery.of(context).size.width < 950;
      final theme = Theme.of(context);

      return DefaultTabController(
        length: tabs.length,
        child: Builder(
          builder: (context) {
            final TabController tabCtrl = DefaultTabController.of(context);

            tabCtrl.addListener(
              () {
                if (!tabCtrl.indexIsChanging) {
                  controller.currentTab.value = tabs[tabCtrl.index];
                  if (controller.isSearch.value || controller.isFilter.value) {
                    controller.resetFilterEvent();
                    controller.searchController.clear();
                    controller.searchQuery.value = "";
                  }
                }
              },
            );

            return Scaffold(
              appBar: AppBar(
                elevation: 0,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                bottom: PreferredSize(
                  preferredSize: Size.fromHeight(
                      isSmall ? kToolbarHeight + 5 : kToolbarHeight - 40),
                  child: Obx(
                    () {
                      if (InventarisController.isLoading.value &&
                          InventarisController.isLoadingFirst.value) {
                        return SizedBox.shrink();
                      }
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: isSmall
                            ? Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  (AllMaterial.isDesktop)
                                      ? SingleChildScrollView(
                                          scrollDirection: Axis.horizontal,
                                          child: Row(
                                            children: _buildActions(
                                                isSmall, theme, context),
                                          ),
                                        )
                                      : Row(
                                          children: _buildActions(
                                              isSmall, theme, context),
                                        ),
                                  const SizedBox(height: 5),
                                  TabBar(
                                    isScrollable: true,
                                    tabAlignment: TabAlignment.start,
                                    indicatorColor:
                                        Theme.of(context).colorScheme.primary,
                                    tabs:
                                        tabs.map((t) => Tab(text: t)).toList(),
                                    dividerColor:
                                        theme.dividerColor.withOpacity(0.4),
                                  ),
                                ],
                              )
                            : Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  TabBar(
                                    isScrollable: true,
                                    tabAlignment: TabAlignment.start,
                                    indicatorColor:
                                        Theme.of(context).colorScheme.primary,
                                    tabs:
                                        tabs.map((t) => Tab(text: t)).toList(),
                                    dividerColor:
                                        theme.dividerColor.withOpacity(0.4),
                                  ),
                                  Row(
                                    children:
                                        _buildActions(isSmall, theme, context),
                                  ),
                                ],
                              ),
                      );
                    },
                  ),
                ),
              ),
              body: Obx(
                () {
                  if (InventarisController.isLoading.value &&
                      InventarisController.isLoadingFirst.value) {
                    return Container(
                      alignment: Alignment.center,
                      height: Get.height,
                      child: AppLoadingIndicator(
                        showText: true,
                        message: "Memuat data terbaru...",
                      ),
                    );
                  }
                  return FutureBuilder(
                    future: null,
                    // PertandinganMultiEventJuriController
                    //         .isLoadingFirst.value
                    //     ? null
                    //     : PertandinganMultiEventJuriController.getAllEvents(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return AppLoadingIndicator(showText: true);
                      } else {
                        return TabBarView(
                          children: tabs.map(
                            (tab) {
                              return Obx(
                                () {
                                  final filtered =
                                      controller.filteredInventarisPage;

                                  //  controller.isSearch.value ||
                                  //         controller.isFilter.value
                                  //     ? PertandinganMultiEventJuriController
                                  //         .filteredEvent
                                  //     : controller.filteredEvents;
                                  if (filtered.isEmpty) {
                                    return Center(
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.grid_off_sharp,
                                            size:
                                                AllMaterial.isDesktop ? 96 : 50,
                                            color: theme.colorScheme.onSurface
                                                .withOpacity(0.1),
                                          ),
                                          const SizedBox(height: 16),
                                          Obx(
                                            () => Text(
                                              controller.isFilter.value ||
                                                      controller.isSearch.value
                                                  ? 'Tidak ditemukan'
                                                  : 'Belum Ada Pertandingan Event',
                                              style: theme
                                                  .textTheme.headlineSmall
                                                  ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                color: theme
                                                    .colorScheme.onSurface
                                                    .withOpacity(0.7),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            // controller.isSearch.value ||
                                            //         controller.isFilter.value
                                            //     ? 'Coba cari dengan kata kunci lain'
                                            //     : AllMaterial.isdminTeam ||
                                            //             AllMaterial
                                            //                 .isIndependenAdmin ||
                                            //             AllMaterial.isJuri
                                            //         ? 'Semua data Event akan tampil di sini.'
                                            //         :
                                            'Klik tombol "+ Tambah" untuk membuat event baru.',
                                            textAlign: TextAlign.center,
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(
                                              color: theme.colorScheme.onSurface
                                                  .withOpacity(0.6),
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  } else {
                                    return SingleChildScrollView(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16),
                                        child: Wrap(
                                          spacing: 16,
                                          runSpacing: 16,
                                          children: List.generate(
                                            filtered.length,
                                            (index) {
                                              return LayoutBuilder(builder:
                                                  (context, constraints) {
                                                final isSmallScreen =
                                                    constraints.maxWidth < 600;
                                                return ConstrainedBox(
                                                  constraints: BoxConstraints(
                                                      maxWidth: isSmallScreen
                                                          ? Get.width
                                                          : Get.width / 4),
                                                  child: InventarisItem(
                                                    item: filtered[index],
                                                  ),
                                                );
                                              });
                                            },
                                          ),
                                        ),
                                      ),
                                    );
                                  }
                                },
                              );
                            },
                          ).toList(),
                        );
                      }
                    },
                  );
                },
              ),
            );
          },
        ),
      );
    });
  }
}

class InventarisItem extends StatelessWidget {
  final ItemModel item;
  const InventarisItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final double imageHeight = HomeController.isLarge.value ? 150 : 80;
    var theme = Theme.of(context);

    return ConstrainedBox(
      constraints: BoxConstraints(
        maxWidth: HomeController.isLarge.value ? 260 : 180,
        minWidth: 180,
      ),
      child: Material(
        color: theme.cardColor,
        elevation: 2,
        shadowColor: Colors.black12,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                return Dialog(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 350),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Nama + status
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    item.name ?? "-",
                                    style: theme.textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: _statusColor(item.status)
                                        .withOpacity(0.15),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    _statusText(item.status),
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                      color: _statusColor(item.status),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),

                            Text(
                              "Deskripsi: ${item.description ?? '-'}",
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Serial Number: ${item.serialNumber ?? '-'}",
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Brand: ${item.brand ?? '-'}",
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Model: ${item.model ?? '-'}",
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "Lokasi: ${item.location ?? '-'}",
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 18),
                                const SizedBox(width: 6),
                                Text(
                                  "Tanggal Beli: ${item.purchaseDate != null ? DateFormat('dd MMM yyyy').format(item.purchaseDate!) : '-'}",
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            if (item.purchasePrice != null)
                              Row(
                                children: [
                                  const Icon(Icons.attach_money, size: 18),
                                  const SizedBox(width: 6),
                                  Text(
                                    "Harga: Rp${item.purchasePrice!.toStringAsFixed(0)}",
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w600),
                                  ),
                                ],
                              ),
                            const SizedBox(height: 16),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => Navigator.pop(context),
                                child: const Text("Tutup"),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Foto / placeholder
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Stack(
                        children: [
                          // Gambar / placeholder
                          (item.photoUrl != null && item.photoUrl!.isNotEmpty)
                              ? Image.asset(
                                  item.photoUrl!,
                                  height: imageHeight,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      _placeholder(imageHeight, theme),
                                )
                              : _placeholder(imageHeight, theme),
                          // Overlay hitam transparan
                          Container(
                            height: imageHeight,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.black.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 8),
                    // Nama item
                    Text(
                      item.name ?? "-",
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    // Kondisi barang
                    Text(
                      "Kondisi: ${conditionText(item.condition ?? '-')}",
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: Colors.grey[700]),
                    ),
                    // Lokasi
                    Text(
                      "Lokasi: ${item.location ?? '-'}",
                      style: theme.textTheme.bodySmall
                          ?.copyWith(color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 8),
                    // Tanggal dibuat
                    Row(
                      children: [
                        const Icon(Icons.access_time,
                            size: 14, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          "Dibuat: ${DateFormat('dd MMM yyyy').format(item.createdAt ?? DateTime.now())}",
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ],
                ),
                // Badge status
                Positioned(
                  top: 0,
                  right: 0,
                  child: StatusBadge(status: item.status ?? ""),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _placeholder(double height, ThemeData theme) {
    return Container(
      height: height,
      width: double.infinity,
      color: theme.colorScheme.primaryContainer.withOpacity(0.8),
      child: const Center(
        child: Icon(Icons.inventory, size: 40, color: Colors.white),
      ),
    );
  }

  Color _statusColor(String? status) {
    switch (status?.toLowerCase()) {
      case "tersedia":
        return Colors.green;
      case "dipinjam":
        return Colors.orange;
      case "maintenance":
        return Colors.blue;
      case "dihapus":
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  String _statusText(String? status) {
    switch (status?.toLowerCase()) {
      case "tersedia":
        return "Tersedia";
      case "dipinjam":
        return "Dipinjam";
      case "maintenance":
        return "Maintenance";
      case "dihapus":
        return "Dihapus";
      default:
        return status ?? "-";
    }
  }
}

String conditionText(String? condition) {
  switch (condition) {
    case 'baik':
      return 'Baik';
    case 'rusak_ringan':
      return 'Rusak Ringan';
    case 'rusak_berat':
      return 'Rusak Berat';
    case 'hilang':
      return 'Hilang';
    default:
      return condition ?? "-";
  }
}

List<Widget> _buildActions(
    bool isSmall, ThemeData theme, BuildContext context) {
  return [
    (AllMaterial.isDesktop)
        ? ConstrainedBox(
            constraints: BoxConstraints(maxWidth: Get.width * 0.15),
            child: Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: theme.dividerColor.withOpacity(
                      Theme.of(context).brightness == Brightness.dark
                          ? 0.4
                          : 0.2),
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      focusNode: controller.searchFocusNode,
                      controller: controller.searchController,
                      onChanged: (value) {
                        controller.searchQuery.value = value;
                      },
                      onTapOutside: (event) {
                        controller.searchFocusNode.unfocus();
                        controller.searchController.clear();
                        controller.searchQuery.value = "";
                      },
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                      decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 6,
                          ),
                          border: InputBorder.none,
                          hintText: 'Cari...',
                          hintStyle: TextStyle(
                            color: theme.colorScheme.primary,
                          )),
                    ),
                  ),
                  Obx(
                    () => (controller.searchQuery.value.isNotEmpty)
                        ? InkWell(
                            onTap: () {
                              controller.searchController.clear();
                              controller.searchQuery.value = "";
                            },
                            child: Icon(
                              Icons.clear,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                          )
                        : SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          )
        : Expanded(
            child: Container(
              height: 38,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(
                  color: theme.dividerColor.withOpacity(
                      Theme.of(context).brightness == Brightness.dark
                          ? 0.4
                          : 0.2),
                ),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.search,
                    size: 18,
                    color: theme.colorScheme.primary,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: TextField(
                      focusNode: controller.searchFocusNode,
                      controller: controller.searchController,
                      onChanged: (value) {
                        controller.searchQuery.value = value;
                      },
                      onTapOutside: (event) {
                        controller.searchController.clear();
                        controller.searchQuery.value = "";
                        controller.searchFocusNode.unfocus();
                      },
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.primary,
                      ),
                      decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(
                            vertical: 6,
                          ),
                          border: InputBorder.none,
                          hintText: 'Cari...',
                          hintStyle: TextStyle(
                            color: theme.colorScheme.primary,
                          )),
                    ),
                  ),
                  Obx(
                    () => (controller.searchQuery.value.isNotEmpty)
                        ? InkWell(
                            onTap: () {
                              controller.searchController.clear();
                              controller.searchQuery.value = "";
                            },
                            child: Icon(
                              Icons.clear,
                              size: 16,
                              color: theme.colorScheme.primary,
                            ),
                          )
                        : SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ),
    const SizedBox(width: 6),
    FilterActionBar(
      isSmall: isSmall,
      isFilter: controller.isFilter,
      countFilter: controller.countFilter,
      onFilter: () {
        // final statusFilter = FilterItem<String?>(
        //   label: "Status",
        //   type: FilterType.dropdown,
        //   options: InventarisController.listAllInventaris
        //       .map((e) => e.brand)
        //       .toSet()
        //       .toList(),
        //   value: controller.filterStatus,
        // );

        // final tingkatFilter = FilterItem<String?>(
        //   label: "Tingkat",
        //   type: FilterType.dropdown,
        //   options: InventarisController.listAllInventaris
        //       .map((e) => e.brand)
        //       .toSet()
        //       .toList(),
        //   value: controller.filterTingkat,
        // );

        // AllMaterial.openFilterDialog(
        //   title: "Event",
        //   context: context,
        //   onReset: () {
        //     controller.resetFilterEvent();
        //   },
        //   onApply: () {
        //     controller.filterEvent(
        //       status: controller.filterStatus.value,
        //       tingkat: controller.filterTingkat.value,
        //     );
        //   },
        //   items: [
        //     statusFilter.toWidget(
        //         context, (v) => controller.filterStatus.value = v),
        //     const SizedBox(height: 15),
        //     tingkatFilter.toWidget(
        //         context, (v) => controller.filterTingkat.value = v),
        //   ],
        // );
      },
      onResetFilter: () {
        controller.resetFilterEvent();
        controller.searchController.clear();
        controller.searchQuery.value = "";
      },
    ),
    if (AllMaterial.isAdmin)
      Row(
        children: [
          const SizedBox(width: 6),
          (HomeController.isLarge.value)
              ? ElevatedButton.icon(
                  icon: const Icon(Icons.add, size: 18),
                  label: const Text('Tambah'),
                  onPressed: () {
                    controller.selectedIndex.value = -1;
                    controller.openAdd();
                    HomeController.pageName.value = "Inventaris";
                    HomeController.selectedBeforeAdd.value =
                        HomeController.selectedIndex.value;
                    HomeController.openTambahDataBaru(
                      items: ItemForm(
                        controller: controller,
                      ),
                      name: "Inventaris",
                      onSave: () {
                        controller.saveInventaris();
                      },
                      onCancel: () {
                        controller.clearForm();
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    minimumSize: const Size(40, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                )
              : ElevatedButton(
                  onPressed: () {
                    controller.selectedIndex.value = -1;
                    controller.openAdd();
                    HomeController.pageName.value = "Inventaris";
                    HomeController.selectedBeforeAdd.value =
                        HomeController.selectedIndex.value;
                    HomeController.openTambahDataBaru(
                      items: ItemForm(
                        controller: controller,
                      ),
                      name: "Inventaris",
                      onSave: () {
                        // controller.saveInventaris();
                      },
                      onCancel: () {
                        // controller.clearForm();
                      },
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    minimumSize: const Size(40, 36),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Icon(Icons.add, size: 18),
                ),
        ],
      ),
  ];
}

class ItemForm extends StatelessWidget {
  final InventarisController controller;
  const ItemForm({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    InputDecoration inputDecoration(String hint, {RxString? error}) {
      return InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: theme.cardColor,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(
            color: theme.dividerColor.withOpacity(0.4),
          ),
        ),
        hintStyle: TextStyle(fontWeight: FontWeight.normal),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: theme.colorScheme.primary),
        ),
        errorText: error == null || error.value.isEmpty ? null : error.value,
      );
    }

    Widget inputField(Widget child,
        {required String label, bool isImportant = false}) {
      return SizedBox(
        width: 300,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(label,
                    style: theme.textTheme.bodyMedium
                        ?.copyWith(fontWeight: FontWeight.w500)),
                const SizedBox(width: 4),
                if (isImportant)
                  Text("*",
                      style: theme.textTheme.bodyLarge
                          ?.copyWith(color: Colors.red)),
              ],
            ),
            const SizedBox(height: 5),
            child,
          ],
        ),
      );
    }

    return Obx(() {
      if (InventarisController.isLoading.value) {
        return Center(
          child:
              AppLoadingIndicator(showText: true, message: "Memproses aksi..."),
        );
      }

      return SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              // Kategori (Dropdown)
              inputField(
                Obx(() {
                  final value = controller.selectedCategory.value.isNotEmpty
                      ? controller.selectedCategory.value
                      : null;
                  return DropdownButtonFormField<String>(
                    value: value,
                    items: controller.categoryList
                        .map((c) => DropdownMenuItem(
                            value: c.id.toString(), child: Text(c.name)))
                        .toList(),
                    onChanged: (v) {
                      controller.selectedCategory.value = v ?? '';
                    },
                    decoration: inputDecoration("Pilih Kategori"),
                  );
                }),
                label: "Kategori",
                isImportant: true,
              ),

              // Nama Item
              inputField(
                TextField(
                  controller: controller.nameC,
                  onChanged: controller.handleChange,
                  decoration: inputDecoration("Masukkan nama item",
                      error: controller.nameError),
                ),
                label: "Nama Item",
                isImportant: true,
              ),

              // Deskripsi
              inputField(
                TextField(
                  controller: controller.descC,
                  onChanged: controller.handleChange,
                  maxLines: 3,
                  decoration: inputDecoration("Masukkan deskripsi"),
                ),
                label: "Deskripsi",
              ),

              // Brand
              inputField(
                  TextField(
                    controller: controller.brandC,
                    onChanged: controller.handleChange,
                    decoration: inputDecoration("Masukkan brand"),
                  ),
                  label: "Brand",
                  isImportant: true),

              // Model
              inputField(
                  TextField(
                    controller: controller.modelC,
                    onChanged: controller.handleChange,
                    decoration: inputDecoration("Masukkan model"),
                  ),
                  label: "Model",
                  isImportant: true),

              // Serial Number
              inputField(
                TextField(
                  controller: controller.serialC,
                  onChanged: controller.handleChange,
                  decoration: inputDecoration("Masukkan serial number"),
                ),
                label: "Serial Number",
                isImportant: true,
              ),

              // Lokasi
              inputField(
                TextField(
                  controller: controller.locationC,
                  onChanged: controller.handleChange,
                  decoration: inputDecoration("Lokasi penyimpanan"),
                ),
                label: "Lokasi",
              ),

              // Harga Beli
              inputField(
                  TextField(
                    controller: controller.priceC,
                    keyboardType: TextInputType.number,
                    onChanged: controller.handleChange,
                    decoration: inputDecoration("Masukkan harga pembelian"),
                  ),
                  label: "Harga Pembelian",
                  isImportant: true),

              // Tanggal Beli
              inputField(
                GestureDetector(
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate:
                          controller.purchaseDate.value ?? DateTime.now(),
                      firstDate: DateTime(2000),
                      lastDate: DateTime(2100),
                    );
                    if (picked != null) controller.purchaseDate.value = picked;
                  },
                  child: AbsorbPointer(
                    child: Obx(() => TextField(
                          readOnly: true,
                          controller: TextEditingController(
                            text: controller.purchaseDate.value != null
                                ? DateFormat('yyyy-MM-dd')
                                    .format(controller.purchaseDate.value!)
                                : '',
                          ),
                          decoration:
                              inputDecoration("Tanggal Pembelian").copyWith(
                            suffixIcon: const Icon(Icons.date_range),
                          ),
                        )),
                  ),
                ),
                isImportant: true,
                label: "Tanggal Pembelian",
              ),

              // Kondisi (Dropdown)
              inputField(
                DropdownButtonFormField<String>(
                  value: controller.condition.value.isEmpty
                      ? null
                      : controller.condition.value,
                  items: ['Baik', 'Rusak Ringan', 'Rusak Berat', 'Hilang']
                      .map((e) => DropdownMenuItem(
                          value: e, child: Text(e.capitalizeFirst!)))
                      .toList(),
                  onChanged: (v) => controller.condition.value = v ?? '',
                  decoration: inputDecoration("Pilih kondisi"),
                ),
                label: "Kondisi",
                isImportant: true,
              ),

              // Status (Dropdown)
              inputField(
                DropdownButtonFormField<String>(
                  value: controller.status.value.isEmpty
                      ? null
                      : controller.status.value,
                  items: ['Tersedia', 'Dipinjam', 'Maintenance', 'Dihapus']
                      .map((e) => DropdownMenuItem(
                          value: e, child: Text(e.capitalizeFirst!)))
                      .toList(),
                  onChanged: (v) => controller.status.value = v ?? '',
                  decoration: inputDecoration("Pilih status"),
                ),
                label: "Status",
                isImportant: true,
              ),

              // Upload Foto
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Foto Item",
                      style: theme.textTheme.bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 500),
                    child: UploadPlaceholder(
                      isSampul: true,
                      url: controller.photoUrl,
                      onFileSelected: (f) {
                        controller.filePhoto.value = f;
                        controller.handleChange(f?.path ?? "");
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    });
  }
}
