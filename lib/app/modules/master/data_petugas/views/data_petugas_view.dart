import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/petugas_model.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/master_table.dart';

import '../controllers/data_petugas_controller.dart';

final controller = Get.put(DataPetugasController());

class DataPetugasView extends GetView<DataPetugasController> {
  const DataPetugasView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Obx(
          () {
            if (DataPetugasController.isLoading.value &&
                DataPetugasController.isLoadingFirst.value) {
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
                  // DataPetugasController.isLoadingFirst.value
                  // ? null
                  null,
              // DataPetugasController.getAllAdminKlub(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return AppLoadingIndicator(showText: true);
                } else {
                  return Obx(
                    () => MasterTable<PetugasModel>(
                      onResetFilter: () {
                        // controller.resetFilter();
                      },
                      countFilter: controller.countFilter,
                      isFilter: controller.isFilter,
                      isSearch: controller.isSearch,
                      currentPage: DataPetugasController.currentPage,
                      totalPage: DataPetugasController.pageCount,
                      totalRecord: DataPetugasController.recordCount,
                      onNextPage: () {
                        if (DataPetugasController.currentPage.value <
                            DataPetugasController.pageCount.value) {
                          DataPetugasController.currentPage.value++;
                          // DataPetugasController.getAllAdminKlub();
                        }
                      },
                      onPrevPage: () {
                        if (DataPetugasController.currentPage.value > 1) {
                          DataPetugasController.currentPage.value--;
                          // DataPetugasController.getAllAdminKlub();
                        }
                      },
                      selectedIndex: controller.selectedIndex,
                      onRowSelect: (index) {
                        controller.selectedIndex.value = index;
                      },
                      title: 'Kelola Data Petugas',
                      columns: HomeController.isLarge.value
                          ? [
                              'Nama Lengkap',
                              'Username',
                              'Department',
                              'Sedang aktif',
                            ]
                          : [
                              'Nama Pengguna',
                              'Sedang aktif',
                            ],
                      data:
                          controller.isSearch.value || controller.isFilter.value
                              ? DataPetugasController.filteredPetugas
                              : DataPetugasController.listAllPetugas,
                      buildRowCells: (petugas, index) =>
                          HomeController.isLarge.value
                              ? [
                                  Text(petugas.fullName ?? "-"),
                                  Text(petugas.username ?? "-"),
                                  Text(petugas.department ?? "-"),
                                  Text("${petugas.isActive ?? false}"),
                                ]
                              : [
                                  Text(petugas.fullName ?? "-"),
                                  Text("${petugas.isActive ?? false}"),
                                ],
                      onTap: (index) {
                        var data = controller.isFilter.value ||
                                controller.isSearch.value
                            ? DataPetugasController.filteredPetugas
                            : DataPetugasController.listAllPetugas;
                        AllMaterial.openDetailDialog<PetugasModel>(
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
                          currentPage: DataPetugasController.currentPage,
                          context: context,
                          index: index,
                          columns: [
                            'Nama Lengkap',
                            'Username',
                            'Department',
                            'Sedang aktif',
                            'Dibuat',
                          ],
                          buildRowCells: (petugas, index) => [
                            Text(petugas.fullName ?? "-"),
                            Text(petugas.username ?? "-"),
                            Text(petugas.department ?? "-"),
                            Text("${petugas.isActive ?? false}"),
                            Text(petugas.createdAt?.toTanggalIndonesia ?? "-"),
                          ],
                          row: data[index],
                        );
                      },
                      onAddData: () {
                        HomeController.pageName.value = "Petugas";
                        HomeController.selectedBeforeAdd.value =
                            HomeController.selectedIndex.value;
                        HomeController.openTambahDataBaru(
                          isChanged: controller.hasChanged,
                          items: UserForm(
                            controller: controller,
                          ),
                          name: "Petugas",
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
                        //     ? DataPetugasController.filteredAdmin
                        //     : DataPetugasController.listAdmin;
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
                        //     ? DataPetugasController.filteredPetugas
                        //     : DataPetugasController.listPetugas;
                        // controller.selectedIndex.value = index;
                        // controller.deleteAdminKlub(data[index].id ?? 0);
                      },
                      onSearch: (value) {
                        // DataPetugasController.searchAdminKlub(value ?? "");
                      },
                      onShare: () {},
                      showAction: true,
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
                        //     if (DataPetugasController.currentPage.value != 1 &&
                        //         DataPetugasController.listAllAdmin.isNotEmpty) {
                        //       DataPetugasController.currentPage.value == 1;
                        //       DataPetugasController.getAllAdminKlub();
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

class UserForm extends StatelessWidget {
  final DataPetugasController controller;
  const UserForm({super.key, required this.controller});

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
        hintStyle: const TextStyle(fontWeight: FontWeight.normal),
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
      if (DataPetugasController.isLoading.value) {
        return const Center(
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
              // Username
              inputField(
                TextField(
                  controller: controller.usernameC,
                  onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Masukkan username",
                      error: controller.usernameError),
                ),
                label: "Username",
                isImportant: true,
              ),

              // Email
              inputField(
                TextField(
                  controller: controller.emailC,
                  onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Masukkan email",
                      error: controller.emailError),
                ),
                label: "Email",
                isImportant: true,
              ),

              // Password
              inputField(
                Obx(() => TextField(
                      controller: controller.passwordC,
                      onChanged: (_) => controller.handleChange(),
                      obscureText: controller.obscurePassword.value,
                      decoration: inputDecoration("Masukkan password",
                              error: controller.passwordError)
                          .copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(controller.obscurePassword.value
                              ? Icons.visibility_off
                              : Icons.visibility),
                          onPressed: () => controller.obscurePassword.toggle(),
                        ),
                      ),
                    )),
                label: "Password",
                isImportant: true,
              ),

              // Full Name
              inputField(
                TextField(
                  controller: controller.fullNameC,
                  onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Masukkan nama lengkap",
                      error: controller.fullNameError),
                ),
                label: "Nama Lengkap",
                isImportant: true,
              ),

              // Department
              inputField(
                TextField(
                  controller: controller.departmentC,
                  onChanged: (_) => controller.handleChange(),
                  decoration: inputDecoration("Masukkan nama departemen"),
                ),
                label: "Departemen",
              ),
            ],
          ),
        ),
      );
    });
  }
}
