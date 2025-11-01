import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sarpras_smeda/app/data/models/item_model.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/master_table.dart';
import 'package:sarpras_smeda/app/utils/upload_placeholder.dart';

import '../controllers/data_barang_controller.dart';

final controller = Get.put(DataBarangController());

class DataBarangView extends GetView<DataBarangController> {
  const DataBarangView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Obx(
          () {
            if (DataBarangController.isLoading.value &&
                DataBarangController.isLoadingFirst.value) {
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
              future:
                  // DataBarangController.isLoadingFirst.value
                  // ? null
                  null,
              // DataBarangController.getAllAdminKlub(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return AppLoadingIndicator(showText: true);
                } else {
                  return Obx(
                    () => MasterTable<ItemModel>(
                      onResetFilter: () {
                        // controller.resetFilter();
                      },
                      countFilter: controller.countFilter,
                      isFilter: controller.isFilter,
                      isSearch: controller.isSearch,
                      currentPage: DataBarangController.currentPage,
                      totalPage: DataBarangController.pageCount,
                      totalRecord: DataBarangController.recordCount,
                      onNextPage: () {
                        if (DataBarangController.currentPage.value <
                            DataBarangController.pageCount.value) {
                          DataBarangController.currentPage.value++;
                          // DataBarangController.getAllAdminKlub();
                        }
                      },
                      onPrevPage: () {
                        if (DataBarangController.currentPage.value > 1) {
                          DataBarangController.currentPage.value--;
                          // DataBarangController.getAllAdminKlub();
                        }
                      },
                      selectedIndex: controller.selectedIndex,
                      onRowSelect: (index) {
                        controller.selectedIndex.value = index;
                      },
                      title: 'Kelola Data Barang',
                      columns: HomeController.isLarge.value
                          ? [
                              'Nama Barang',
                              'Kategori',
                              'Brand',
                              'Status',
                              'Kondisi',
                            ]
                          : [
                              'Nama Barang',
                              'Status',
                            ],
                      data:
                          controller.isSearch.value || controller.isFilter.value
                              ? DataBarangController.filteredBarang
                              : DataBarangController.listAllBarang,
                      buildRowCells: (item, index) =>
                          HomeController.isLarge.value
                              ? [
                                  Text(item.name ?? "-"),
                                  Text("Alat Tulis"),
                                  Text(item.brand ?? "-"),
                                  Text(statusText(item.status ?? "-")),
                                  Text(conditionText(item.condition ?? "-")),
                                ]
                              : [
                                  Text(item.name ?? "-"),
                                  Text(statusText(item.status ?? "-")),
                                ],
                      onTap: (index) {
                        var data = controller.isFilter.value ||
                                controller.isSearch.value
                            ? DataBarangController.filteredBarang
                            : DataBarangController.listAllBarang;
                        AllMaterial.openDetailDialog<ItemModel>(
                          onEdit: () {
                            // controller.idAdmin.value = data[index].id ?? 0;
                            // controller.openEdit();
                            // controller.selectedIndex.value = index;
                            // HomeController.pageName.value = "Admin Klub";
                            // HomeController.selectedBeforeAdd.value =
                            //     HomeController.selectedIndex.value;
                            // HomeController.openTambahDataBaru(
                            //   isChanged: controller.hasChanged,
                            //   isEdit: true,
                            //   items: AdminKlubForm(
                            //     controller: controller,
                            //   ),
                            //   name: "Admin Klub",
                            //   onSave: () {
                            //     controller.saveAdminKlub();
                            //   },
                            //   onCancel: () {
                            //     controller.clearForm();
                            //   },
                            // );
                          },
                          onDelete: () {
                            // controller.selectedIndex.value = index;
                            // controller.deleteAdminKlub(data[index].id ?? 0);
                          },
                          currentPage: DataBarangController.currentPage,
                          context: context,
                          index: index,
                          columns: [
                            'Nama Barang',
                            'Kategori',
                            'Brand',
                            'Model',
                            'Status',
                            'Kondisi',
                          ],
                          buildRowCells: (item, index) => [
                            Text(item.name ?? "-"),
                            Text("Alat Tulis"),
                            Text(item.brand ?? "-"),
                            Text(item.model ?? "-"),
                            Text(statusText(item.status ?? "-")),
                            Text(conditionText(item.condition ?? "-")),
                          ],
                          row: data[index],
                        );
                      },
                      onAddData: !AllMaterial.isAdmin
                          ? null
                          : () {
                              HomeController.pageName.value = "Barang";
                              HomeController.selectedBeforeAdd.value =
                                  HomeController.selectedIndex.value;
                              HomeController.openTambahDataBaru(
                                isChanged: DataBarangController.hasChanged,
                                items: ItemForm(
                                  controller: controller,
                                ),
                                name: "Barang",
                                onSave: () {
                                  // controller.saveAdminKlub();
                                },
                                onCancel: () {
                                  // controller.clearForm();
                                },
                              );
                            },
                      onEdit: (index) {
                        // var data = controller.isFilter.value ||
                        //         controller.isSearch.value
                        //     ? DataBarangController.filteredAdmin
                        //     : DataBarangController.listAdmin;
                        // controller.idAdmin.value = data[index].id ?? 0;
                        // controller.openEdit();
                        // controller.selectedIndex.value = index;
                        // HomeController.pageName.value = "Admin Klub";
                        // HomeController.selectedBeforeAdd.value =
                        //     HomeController.selectedIndex.value;
                        // HomeController.openTambahDataBaru(
                        //   isChanged: controller.hasChanged,
                        //   isEdit: true,
                        //   items: AdminKlubForm(
                        //     controller: controller,
                        //   ),
                        //   name: "Admin Klub",
                        //   onSave: () {
                        //     controller.saveAdminKlub();
                        //   },
                        //   onCancel: () {
                        //     controller.clearForm();
                        //   },
                        // );
                      },
                      onDelete: (index) {
                        // var data = controller.isFilter.value ||
                        //         controller.isSearch.value
                        //     ? DataBarangController.filteredPetugas
                        //     : DataBarangController.listPetugas;
                        // controller.selectedIndex.value = index;
                        // controller.deleteAdminKlub(data[index].id ?? 0);
                      },
                      onSearch: (value) {
                        // DataBarangController.searchAdminKlub(value ?? "");
                      },
                      onShare: () {},
                      showAction: AllMaterial.isAdmin,
                      showFilter: true,
                      onFilter: () {
                        // var klub = KlubController.listAllKlub;

                        // if (klub.isEmpty &&
                        //     KlubController.isLoadingFirst.isFalse) {
                        //   KlubController.getAllKlub();
                        // }
                        // final klubFilter = FilterItem<int>(
                        //   label: "Tim Asal",
                        //   type: FilterType.dropdown,
                        //   menuItems: KlubController.listAllKlub
                        //       .map(
                        //         (k) => DropdownMenuItem<int>(
                        //           value: k.id,
                        //           child: Text(k.namaTeam ?? ''),
                        //         ),
                        //       )
                        //       .toList(),
                        //   value: controller.filterIdKlub,
                        // );

                        // AllMaterial.openFilterDialog(
                        //   title: "Admin Klub",
                        //   context: context,
                        //   onReset: () {
                        //     controller.resetFilter();
                        //   },
                        //   onApply: () {
                        //     if (DataBarangController.currentPage.value != 1 &&
                        //         DataBarangController.listAllAdmin.isNotEmpty) {
                        //       DataBarangController.currentPage.value == 1;
                        //       DataBarangController.getAllAdminKlub();
                        //     }
                        //     controller.filterAdminKlub(
                        //       team: controller.filterIdKlub.value,
                        //     );
                        //   },
                        //   items: [
                        //     klubFilter.toWidget(context, (v) {
                        //       controller.filterIdKlub.value = v ?? 0;
                        //     }),
                        //   ],
                        // );
                      },
                    ),
                  );
                }
              },
            );
          },
        ),
      ),
    );
  }
}

String statusText(String? status) {
  switch (status?.toLowerCase()) {
    case 'tersedia':
      return 'Tersedia';
    case 'dipinjam':
      return 'Sedang Dipinjam';
    case 'maintenance':
      return 'Dalam Perbaikan';
    case 'dihapus':
      return 'Dihapus';
    default:
      return status ?? "-";
  }
}

String conditionText(String? condition) {
  switch (condition?.toLowerCase()) {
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

class ItemForm extends StatelessWidget {
  final DataBarangController controller;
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
      if (DataBarangController.isLoading.value) {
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
