import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sarpras_smeda/app/data/models/audit_log_model.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';
import 'package:sarpras_smeda/app/utils/app_loading.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';
import 'package:sarpras_smeda/app/utils/master_table.dart';

import '../controllers/audit_log_controller.dart';

final controller = Get.put(AuditLogController());

class AuditLogView extends GetView<AuditLogController> {
  const AuditLogView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Obx(
          () {
            if (AuditLogController.isLoading.value &&
                AuditLogController.isLoadingFirst.value) {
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
                  // AuditLogController.isLoadingFirst.value
                  // ? null
                  null,
              // AuditLogController.getAllAdminKlub(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return AppLoadingIndicator(showText: true);
                } else {
                  return Obx(
                    () => MasterTable<AuditLog>(
                      onResetFilter: () {
                        // controller.resetFilter();
                      },
                      countFilter: controller.countFilter,
                      isFilter: controller.isFilter,
                      isSearch: controller.isSearch,
                      currentPage: AuditLogController.currentPage,
                      totalPage: AuditLogController.pageCount,
                      totalRecord: AuditLogController.recordCount,
                      onNextPage: () {
                        if (AuditLogController.currentPage.value <
                            AuditLogController.pageCount.value) {
                          AuditLogController.currentPage.value++;
                          // AuditLogController.getAllAdminKlub();
                        }
                      },
                      onPrevPage: () {
                        if (AuditLogController.currentPage.value > 1) {
                          AuditLogController.currentPage.value--;
                          // AuditLogController.getAllAdminKlub();
                        }
                      },
                      selectedIndex: controller.selectedIndex,
                      onRowSelect: (index) {
                        controller.selectedIndex.value = index;
                      },
                      title: 'Kelola Data Audit Log',
                      columns: HomeController.isLarge.value
                          ? [
                              'Nama Pengguna',
                              'Aksi',
                              'Tabel',
                              'Old Values',
                              'New Values',
                              'IP Address',
                              'Waktu',
                            ]
                          : [
                              'Nama Pengguna',
                              'Aksi',
                              'Tabel',
                            ],
                      data:
                          controller.isSearch.value || controller.isFilter.value
                              ? AuditLogController.filteredAudit
                              : AuditLogController.listAllAudit,
                      buildRowCells: (audit, index) => HomeController
                              .isLarge.value
                          ? [
                              Text(audit.userName ?? "-"),
                              Text(audit.action ?? "-"),
                              Text(audit.tableName ?? "-"),
                              Text(audit.oldValues != null
                                  ? audit.oldValues?.status ?? "-"
                                  : "-"),
                              Text(audit.newValues != null
                                  ? audit.newValues?.status ?? "-"
                                  : "-"),
                              Text(audit.ipAddress ?? "-"),
                              Text(audit.createdAt?.toTanggalIndonesia ?? "-"),
                            ]
                          : [
                              Text(audit.userName ?? "-"),
                              Text(audit.action ?? "-"),
                              Text(audit.tableName ?? "-"),
                            ],
                      onTap: (index) {
                        var data = controller.isFilter.value ||
                                controller.isSearch.value
                            ? AuditLogController.filteredAudit
                            : AuditLogController.listAllAudit;
                        AllMaterial.openDetailDialog<AuditLog>(
                          onEdit: null,
                          onDelete: null,
                          showAction: false,
                          currentPage: AuditLogController.currentPage,
                          context: context,
                          index: index,
                          columns: const [
                            'Nama Pengguna',
                            'Aksi',
                            'Tabel',
                            'Record ID',
                            'Old Values',
                            'New Values',
                            'IP Address',
                            'Waktu',
                          ],
                          buildRowCells: (audit, index) => [
                            Text(audit.userName ?? "-"),
                            Text(audit.action ?? "-"),
                            Text(audit.tableName ?? "-"),
                            Text("${audit.recordId ?? '-'}"),
                            Text(audit.oldValues != null
                                ? audit.oldValues?.status ?? ""
                                : "-"),
                            Text(audit.newValues != null
                                ? audit.newValues?.status ?? ""
                                : "-"),
                            Text(audit.ipAddress ?? "-"),
                            Text(audit.createdAt?.toIso8601String() ?? "-"),
                          ],
                          row: data[index],
                        );
                      },
                      onAddData: null,
                      onEdit: (index) {
                        // var data = controller.isFilter.value ||
                        //         controller.isSearch.value
                        //     ? AuditLogController.filteredAdmin
                        //     : AuditLogController.listAdmin;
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
                        //     ? AuditLogController.filteredAudit
                        //     : AuditLogController.listAudit;
                        // controller.selectedIndex.value = index;
                        // controller.deleteAdminKlub(data[index].id ?? 0);
                      },
                      onSearch: (value) {
                        // AuditLogController.searchAdminKlub(value ?? "");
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
                        //     if (AuditLogController.currentPage.value != 1 &&
                        //         AuditLogController.listAllAdmin.isNotEmpty) {
                        //       AuditLogController.currentPage.value == 1;
                        //       AuditLogController.getAllAdminKlub();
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
