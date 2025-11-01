import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:sarpras_smeda/app/utils/app_colors.dart';

import '../controllers/pengaturan_controller.dart';

final controller = Get.put(PengaturanController());

class PengaturanView extends GetView<PengaturanController> {
  const PengaturanView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        children: [
          const SectionHeader(title: 'Tampilan'),
          Obx(
            () => SettingTile(
              title: 'Mode Gelap',
              trailing: Switch(
                activeColor: Colors.white,
                activeTrackColor: AppColors.colorPrimary,
                value: controller.isDarkMode,
                onChanged: PengaturanController.toggleTheme,
              ),
              onTap: () =>
                  PengaturanController.toggleTheme(!controller.isDarkMode),
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeader(title: 'Tentang Aplikasi'),
          const SettingTile(
            title: 'Versi',
            subtitle: '1.0.0',
          ),
        ],
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;

  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
          color: Theme.of(context).textTheme.bodySmall?.color?.withOpacity(0.7),
        ),
      ),
    );
  }
}

class SettingTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const SettingTile({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
            ),
            subtitle: subtitle != null
                ? Text(
                    subtitle!,
                    style: TextStyle(
                      fontSize: 13,
                      color: Theme.of(context).textTheme.bodySmall?.color,
                    ),
                  )
                : null,
            trailing: trailing,
          ),
          Divider(
            color: Theme.of(context).dividerColor,
            height: 1,
          ),
        ],
      ),
    );
  }
}
