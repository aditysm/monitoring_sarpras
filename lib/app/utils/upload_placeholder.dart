import 'dart:io';

import 'package:desktop_drop/desktop_drop.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:open_file/open_file.dart';
import 'package:sarpras_smeda/app/utils/toast_dialog.dart';
import 'package:url_launcher/url_launcher.dart';

class UploadPlaceholder extends StatefulWidget {
  final void Function(File?) onFileSelected;
  final RxString? url;
  final bool isSampul;

  const UploadPlaceholder({
    super.key,
    required this.onFileSelected,
    this.url,
    this.isSampul = false,
  });

  @override
  State<UploadPlaceholder> createState() => _UploadPlaceholderState();
}

class _UploadPlaceholderState extends State<UploadPlaceholder> {
  bool _dragging = false;
  File? _currentFile;

  List<String> get _allowedExt => widget.isSampul
      ? ['jpg', 'png', 'jpeg']
      : ['docx', 'xlsx', 'pdf', 'jpg', 'png', 'jpeg'];

  bool get _hasFileOrUrl =>
      _currentFile != null || (widget.url != null && widget.url!.isNotEmpty);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Material(
      child: DropTarget(
        onDragEntered: (_) => setState(() => _dragging = true),
        onDragExited: (_) => setState(() => _dragging = false),
        onDragDone: (details) {
          if (_hasFileOrUrl) return;
          if (details.files.isNotEmpty) {
            final file = details.files.first;
            _handlePickedFile(file.path, file.name);
          }
          setState(() => _dragging = false);
        },
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: () async {
            if (_hasFileOrUrl) {
              if (_currentFile != null) {
                _openCurrentFile();
              } else if (widget.url != null && widget.url!.isNotEmpty) {
                _openCurrentUrl();
              }
            } else {
              final result = await FilePicker.platform.pickFiles(
                type: FileType.custom,
                allowedExtensions: _allowedExt,
              );
              if (result != null && result.files.single.path != null) {
                _handlePickedFile(
                  result.files.single.path!,
                  result.files.single.name,
                );
              }
            }
          },
          child: Container(
            height: 200,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: _dragging
                    ? theme.colorScheme.primary
                    : theme.dividerColor.withOpacity(0.5),
                width: 2,
              ),
              color: _dragging
                  ? theme.colorScheme.primary.withOpacity(0.05)
                  : theme.cardColor,
            ),
            alignment: Alignment.center,
            child: _buildContent(theme),
          ),
        ),
      ),
    );
  }

  Widget _buildContent(ThemeData theme) {
    if (_currentFile != null) {
      return _buildFilePreview(theme, _currentFile!);
    } else if (widget.url != null) {
      return Obx(() {
        if (widget.url!.isNotEmpty) {
          return _buildNetworkPreview(theme, widget.url!.value);
        } else {
          return _buildEmptyContent(theme);
        }
      });
    } else {
      return _buildEmptyContent(theme);
    }
  }

  Widget _buildEmptyContent(ThemeData theme) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          Icons.cloud_upload_outlined,
          size: 48,
          color: _dragging
              ? theme.colorScheme.primary
              : theme.iconTheme.color?.withOpacity(0.5),
        ),
        const SizedBox(height: 12),
        Text(
          'Drag & Drop file di sini\natau klik untuk memilih',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: _dragging
                ? theme.colorScheme.primary
                : theme.textTheme.bodyMedium?.color?.withOpacity(0.7),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '(${_allowedExt.join(', ')})',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.textTheme.bodySmall?.color?.withOpacity(0.6),
          ),
        ),
      ],
    );
  }

  Widget _buildFilePreview(ThemeData theme, File file) {
    final ext = file.path.split('.').last.toLowerCase();
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          if (['jpg', 'png', 'jpeg'].contains(ext))
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.file(
                file,
                height: 50,
                fit: BoxFit.cover,
              ),
            )
          else
            Icon(Icons.insert_drive_file,
                size: 48, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              file.uri.pathSegments.last,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: _clearFile,
            tooltip: 'Hapus file',
          ),
        ],
      ),
    );
  }

  Widget _buildNetworkPreview(ThemeData theme, String url) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          if (widget.isSampul)
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                url,
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            )
          else
            Icon(Icons.insert_drive_file,
                size: 48, color: theme.colorScheme.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              url.split('/').last,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close),
            onPressed: _clearUrl,
            tooltip: 'Hapus file',
          ),
        ],
      ),
    );
  }

  void _handlePickedFile(String path, String name) {
    final ext = name.split('.').last.toLowerCase();
    if (!_allowedExt.contains(ext)) {
      ToastService.show("Format file tidak didukung!");
      return;
    }
    final f = File(path);
    widget.onFileSelected(f);
    setState(() => _currentFile = f);
    ToastService.show("File berhasil diunggah");
  }

  void _clearFile() {
    widget.onFileSelected(null);
    setState(() => _currentFile = null);
  }

  void _clearUrl() {
    widget.url?.value = '';
  }

  void _openCurrentFile() async {
    if (_currentFile == null) return;
    final result = await OpenFile.open(_currentFile!.path);
    debugPrint(result.message);
  }

  void _openCurrentUrl() async {
    if (widget.url == null || widget.url!.isEmpty) return;
    final uri = Uri.parse(widget.url?.value ?? "");
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      ToastService.show("Tidak bisa membuka URL");
    }
  }
}
