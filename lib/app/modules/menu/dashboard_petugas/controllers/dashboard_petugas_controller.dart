import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/utils/app_material.dart';

class DashboardPetugasController extends GetxController {
  static final isLoading = false.obs;
  static final totalBarang = 0.obs;
  static final totalBarangBaik = 0.obs;
  static final totalBarangRusak = 0.obs;
  static final totalBarangMaintenance = 0.obs;
  static final totalPeminjamanAktif = 0.obs;
  static final totalPeminjamanTerlambat = 0.obs;
  static final cover = "".obs;

  final RxInt currentBannerIndex = 0.obs;

  final List<BannerItem> banners = [
    BannerItem(
      image: 'assets/images/banner.jpg',
      title: AllMaterial.role.value.contains("admin")
          ? "Selamat Datang, Admin!"
          : AllMaterial.role.value.contains("petugas")
              ? "Halo, Petugas!"
              : "Halo, Guru!",
      subtitle: AllMaterial.role.value.contains("admin")
          ? "Kelola inventaris, peminjaman, maintenance, dan laporan dengan mudah."
          : AllMaterial.role.value.contains("petugas")
              ? "Catat barang masuk, peminjaman, dan ajukan penghapusan aset."
              : "Ajukan peminjaman & laporkan kerusakan barang dengan cepat.",
    ),
    BannerItem(
      image: 'assets/images/banner2.jpg',
      title: 'Pantau Inventaris',
      subtitle: 'Lihat kondisi barang sekolah secara real-time.',
    ),
    BannerItem(
      image: 'assets/images/banner3.jpg',
      title: 'Peminjaman & Pengembalian',
      subtitle: 'Kelola dan pantau proses peminjaman barang.',
    ),
    BannerItem(
      image: 'assets/images/banner4.jpg',
      title: 'Laporan & Audit',
      subtitle: AllMaterial.role.value.contains("admin")
          ? "Akses laporan lengkap peminjaman, maintenance, dan penghapusan."
          : AllMaterial.role.value.contains("petugas")
              ? "Cek laporan barang dan aktivitas harian."
              : "Lihat riwayat peminjaman Anda.",
    ),
  ];

  late final PageController pageController;
  // ignore: unused_field
  Timer? _timer;

  @override
  void onInit() {
    pageController = PageController();
    super.onInit();

    for (var banner in banners) {
      precacheImage(AssetImage(banner.image), Get.context!);
    }
    pageController.addListener(() {
      final page = pageController.page?.round() ?? 0;
      if (currentBannerIndex.value != page) {
        currentBannerIndex.value = page;
      }
    });
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // await getAllDataStatistik();
      // await getAllEventPending();
      // await getAllBestTimePending();
      // await getAllAtlet();
      // await getAllKlub();
    });

    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (pageController.hasClients) {
        int nextPage = (currentBannerIndex.value + 1) % banners.length;
        pageController.animateToPage(
          nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void jumpToBanner(int index) {
    if (pageController.hasClients) {
      pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }
}

class BannerItem {
  final String image;
  final String title;
  final String subtitle;

  BannerItem({
    required this.image,
    required this.title,
    required this.subtitle,
  });
}
