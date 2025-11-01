import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:sarpras_smeda/app/modules/public/home/controllers/home_controller.dart';

class MasterTable<T> extends StatefulWidget {
  final String title;
  final List<String> columns;
  final RxInt currentPage;
  final RxInt totalPage;
  final RxInt countFilter;
  final RxInt totalRecord;
  final RxBool isFilter;
  final RxBool isSearch;
  final VoidCallback? onAddData;
  final RxList<T> data;
  final List<Widget> Function(T row, int index) buildRowCells;
  final void Function(String? value)? onSearch;
  final VoidCallback onShare;
  final VoidCallback onFilter;
  final VoidCallback onResetFilter;
  final bool? showAction;
  final bool? showFilter;
  final void Function(int index)? onTap;
  final void Function(int index)? onEdit;
  final void Function(int index)? onDelete;
  final RxInt selectedIndex;
  final void Function(int index) onRowSelect;
  final VoidCallback onNextPage;
  final VoidCallback onPrevPage;

  const MasterTable({
    super.key,
    this.title = 'Kelola Data',
    this.showAction = true,
    required this.isFilter,
    required this.isSearch,
    required this.onResetFilter,
    required this.countFilter,
    required this.columns,
    required this.data,
    required this.currentPage,
    required this.totalPage,
    required this.totalRecord,
    required this.buildRowCells,
    this.onAddData,
    required this.onSearch,
    required this.onTap,
    required this.onShare,
    required this.onFilter,
    this.showFilter = true,
    required this.selectedIndex,
    required this.onRowSelect,
    this.onEdit,
    this.onDelete,
    required this.onNextPage,
    required this.onPrevPage,
  });

  @override
  State<MasterTable<T>> createState() => _MasterTableState<T>();
}

class _MasterTableState<T> extends State<MasterTable<T>> {
  final ScrollController _verticalController = ScrollController();

  @override
  void dispose() {
    _verticalController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    debounce<String>(searchQuery, (val) {
      final v = (val).trim();
      if (v.isEmpty) {
        widget.isSearch.value = false;
      } else {
        widget.isSearch.value = true;
        widget.onSearch?.call(searchQuery.value);
      }
    }, time: const Duration(milliseconds: 500));
    super.initState();
  }

  final RxString searchQuery = ''.obs;
  final searchFocusNode = FocusNode();
  final searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final focusNode = FocusNode();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!focusNode.hasFocus) focusNode.requestFocus();
    });

    final theme = Theme.of(context);
    final borderColor = theme.dividerColor.withOpacity(0.4);
    final hoverColor = theme.colorScheme.primary.withOpacity(0.04);
    final isSmall = MediaQuery.of(context).size.width < 600;

    return Shortcuts(
      shortcuts: {
        LogicalKeySet(LogicalKeyboardKey.control, LogicalKeyboardKey.keyN):
            const AddIntent(),
        LogicalKeySet(LogicalKeyboardKey.arrowRight): const NextPageIntent(),
        LogicalKeySet(LogicalKeyboardKey.arrowLeft): const PrevPageIntent(),
      },
      child: Actions(
        actions: {
          AddIntent: CallbackAction<AddIntent>(
              onInvoke: (_) => widget.onAddData?.call()),
          NextPageIntent: CallbackAction<NextPageIntent>(onInvoke: (_) {
            if (widget.currentPage.value < widget.totalPage.value) {
              widget.onNextPage();
            }
            return null;
          }),
          PrevPageIntent: CallbackAction<PrevPageIntent>(onInvoke: (_) {
            if (widget.currentPage.value > 1) {
              widget.onPrevPage();
            }
            return null;
          }),
        },
        child: Focus(
          focusNode: focusNode,
          autofocus: true,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: borderColor, width: 1),
            ),
            child: Obx(() {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  HomeController.isLarge.value
                      ? Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            // Judul Kiri
                            Flexible(
                              flex: 1,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.title,
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    widget.isFilter.value ||
                                            widget.isSearch.value
                                        ? '${widget.data.length} data ditemukan'
                                        : 'Menampilkan ${widget.data.length} dari ${widget.totalRecord.value} data',
                                    style: theme.textTheme.labelSmall?.copyWith(
                                      color: theme.textTheme.bodySmall?.color
                                          ?.withOpacity(0.7),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            const SizedBox(width: 12),

                            Flexible(
                              flex: 3,
                              child: Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 8,
                                runSpacing: 8,
                                alignment: WrapAlignment.end,
                                children: [
                                  ConstrainedBox(
                                    constraints: BoxConstraints(
                                        maxWidth: Get.width * 0.15),
                                    child: Container(
                                      height: 38,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: theme.dividerColor.withOpacity(
                                              Theme.of(context).brightness ==
                                                      Brightness.dark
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
                                              focusNode: searchFocusNode,
                                              controller: searchController,
                                              onChanged: (value) {
                                                searchQuery.value = value;
                                              },
                                              onTapOutside: (event) {
                                                searchFocusNode.unfocus();
                                              },
                                              style: theme.textTheme.bodyMedium
                                                  ?.copyWith(
                                                color:
                                                    theme.colorScheme.primary,
                                              ),
                                              decoration: InputDecoration(
                                                  isDense: true,
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                    vertical: 6,
                                                  ),
                                                  border: InputBorder.none,
                                                  hintText: 'Cari...',
                                                  hintStyle: TextStyle(
                                                    color: theme
                                                        .colorScheme.primary,
                                                  )),
                                            ),
                                          ),
                                          Obx(
                                            () => (searchQuery.value.isNotEmpty)
                                                ? InkWell(
                                                    onTap: () {
                                                      searchController.clear();
                                                      searchQuery.value = "";
                                                    },
                                                    child: Icon(
                                                      Icons.clear,
                                                      size: 16,
                                                      color: theme
                                                          .colorScheme.primary,
                                                    ),
                                                  )
                                                : SizedBox.shrink(),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  _ActionButton(
                                    icon: Icons.share,
                                    label: 'Bagikan',
                                    onPressed: widget.onShare,
                                  ),
                                  widget.showFilter ?? false
                                      ? FilterActionBar(
                                          isSmall: isSmall,
                                          isFilter: widget.isFilter,
                                          countFilter: widget.countFilter,
                                          onFilter: widget.onFilter,
                                          onResetFilter: () {
                                            searchController.clear();
                                            searchQuery.value = "";
                                            widget.onResetFilter();
                                          },
                                        )
                                      : SizedBox.shrink(),
                                  if (widget.onAddData != null)
                                    isSmall
                                        ? ElevatedButton(
                                            onPressed: widget.onAddData,
                                            child: const Icon(Icons.add),
                                          )
                                        : ElevatedButton.icon(
                                            icon: const Icon(Icons.add),
                                            label: const Text('Tambah'),
                                            onPressed: widget.onAddData,
                                          ),
                                ],
                              ),
                            ),
                          ],
                        )
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Judul Kiri
                            Flexible(
                              flex: 1,
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          widget.title,
                                          style: theme.textTheme.titleMedium
                                              ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          'Menampilkan ${widget.data.length} dari ${widget.totalRecord.value} data',
                                          style: theme.textTheme.labelSmall
                                              ?.copyWith(
                                            color: theme
                                                .textTheme.bodySmall?.color
                                                ?.withOpacity(0.7),
                                          ),
                                        ),
                                      ],
                                    ),
                                    SizedBox(width: 15),
                                    _ActionButton(
                                      icon: Icons.share,
                                      label: isSmall ? null : 'Bagikan',
                                      onPressed: widget.onShare,
                                    ),
                                    FilterActionBar(
                                      isSmall: isSmall,
                                      isFilter: widget.isFilter,
                                      countFilter: widget.countFilter,
                                      onFilter: widget.onFilter,
                                      onResetFilter: () {
                                        searchController.clear();
                                        searchQuery.value = "";
                                        widget.onResetFilter();
                                      },
                                    ),
                                    SizedBox(width: 4),
                                    if (widget.onAddData != null)
                                      isSmall
                                          ? ElevatedButton(
                                              onPressed: widget.onAddData,
                                              child: const Icon(Icons.add,
                                                  size: 20),
                                            )
                                          : ElevatedButton.icon(
                                              icon: const Icon(Icons.add),
                                              label: const Text('Tambah'),
                                              onPressed: widget.onAddData,
                                            ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 15),

                            Flexible(
                              flex: 3,
                              child: Wrap(
                                crossAxisAlignment: WrapCrossAlignment.center,
                                spacing: 8,
                                runSpacing: 8,
                                alignment: WrapAlignment.end,
                                children: [
                                  Container(
                                    height: 38,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: theme.dividerColor.withOpacity(
                                            Theme.of(context).brightness ==
                                                    Brightness.dark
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
                                            focusNode: searchFocusNode,
                                            controller: searchController,
                                            onChanged: (value) {
                                              searchQuery.value = value;
                                            },
                                            onTapOutside: (event) {
                                              searchFocusNode.unfocus();
                                            },
                                            style: theme.textTheme.bodyMedium
                                                ?.copyWith(
                                              color: theme.colorScheme.primary,
                                            ),
                                            decoration: InputDecoration(
                                                isDense: true,
                                                contentPadding:
                                                    EdgeInsets.symmetric(
                                                  vertical: 6,
                                                ),
                                                border: InputBorder.none,
                                                hintText: 'Cari...',
                                                hintStyle: TextStyle(
                                                  color:
                                                      theme.colorScheme.primary,
                                                )),
                                          ),
                                        ),
                                        Obx(() => (searchQuery.value.isNotEmpty)
                                            ? InkWell(
                                                onTap: () {
                                                  searchController.clear();
                                                  searchQuery.value = "";
                                                },
                                                child: Icon(
                                                  Icons.clear,
                                                  size: 16,
                                                  color:
                                                      theme.colorScheme.primary,
                                                ),
                                              )
                                            : SizedBox.shrink()),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                  const SizedBox(height: 16),

                  /// HEADER TABLE
                  Container(
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: borderColor, width: 1),
                      ),
                    ),
                    child: Row(
                      children: [
                        _HeaderCell('No.', flex: 1),
                        ...widget.columns
                            .map((col) => _HeaderCell(col, flex: 3)),
                        widget.showAction ?? true
                            ? HomeController.isLarge.value
                                ? _HeaderCell('Aksi', flex: 2)
                                : SizedBox.shrink()
                            : SizedBox.shrink(),
                      ],
                    ),
                  ),

                  /// TABLE
                  Expanded(
                    child: widget.data.isEmpty
                        ? Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.folder_off_rounded,
                                    size:
                                        HomeController.isLarge.value ? 96 : 50,
                                    color: theme.colorScheme.onSurface
                                        .withOpacity(0.1)),
                                const SizedBox(height: 16),
                                Obx(() => Text(
                                      widget.isSearch.value ||
                                              widget.isFilter.value
                                          ? 'Tidak ditemukan'
                                          : 'Belum Ada Data',
                                      style: theme.textTheme.headlineSmall
                                          ?.copyWith(
                                        fontWeight: FontWeight.bold,
                                        color: theme.colorScheme.onSurface
                                            .withOpacity(0.7),
                                      ),
                                    )),
                                const SizedBox(height: 8),
                                Obx(() => Text(
                                      widget.isSearch.value ||
                                              widget.isFilter.value
                                          ? 'Coba cari dengan kata kunci lain'
                                          : widget.onAddData == null
                                              ? 'Semua data akan ditampilkan di sini.'
                                              : 'Klik tombol "${isSmall ? "+" : "+ Tambah"}" untuk menambahkan data baru ke daftar ini.',
                                      textAlign: TextAlign.center,
                                      style:
                                          theme.textTheme.bodyMedium?.copyWith(
                                        color: theme.colorScheme.onSurface
                                            .withOpacity(0.6),
                                      ),
                                    )),
                              ],
                            ),
                          )
                        : Scrollbar(
                            controller: _verticalController,
                            thumbVisibility: true,
                            child: ListView.builder(
                              controller: _verticalController,
                              itemCount: widget.data.length,
                              itemBuilder: (context, index) {
                                final row = widget.data[index];
                                final rowNumber =
                                    ((widget.currentPage.value - 1) * 10) +
                                        (index + 1);

                                return Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    hoverColor: hoverColor,
                                    onTap: () {
                                      widget.selectedIndex.value = index;
                                      widget.onRowSelect(index);
                                      widget.onTap
                                          ?.call(widget.selectedIndex.value);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        border: Border(
                                          bottom: BorderSide(
                                              color: borderColor, width: 1),
                                        ),
                                      ),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8),
                                      child: Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          // Nomor urut
                                          Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Text(
                                                '$rowNumber.',
                                                style:
                                                    theme.textTheme.bodyMedium,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),

                                          // Kolom data
                                          ...widget
                                              .buildRowCells(row, index)
                                              .map(
                                                (cell) => Expanded(
                                                  flex: 3,
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            8.0),
                                                    child: cell,
                                                  ),
                                                ),
                                              ),

                                          // Kolom aksi
                                          if ((widget.showAction ?? true) &&
                                              HomeController.isLarge.value)
                                            Expanded(
                                              flex: 2,
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                child: SingleChildScrollView(
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      IconButton(
                                                        icon: Icon(Icons.edit,
                                                            size: 18,
                                                            color: theme
                                                                .colorScheme
                                                                .primary),
                                                        visualDensity:
                                                            VisualDensity
                                                                .compact,
                                                        onPressed: () => widget
                                                            .onEdit
                                                            ?.call(index),
                                                      ),
                                                      IconButton(
                                                        icon: Icon(Icons.delete,
                                                            size: 18,
                                                            color: theme
                                                                .colorScheme
                                                                .error),
                                                        visualDensity:
                                                            VisualDensity
                                                                .compact,
                                                        onPressed: () => widget
                                                            .onDelete
                                                            ?.call(index),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                  ),

                  HomeController.isLarge.value
                      ? SizedBox.shrink()
                      : widget.data.isNotEmpty
                          ? Align(
                              alignment: Alignment.center,
                              child: Text(
                                "*Ketuk data untuk melihat lebih detil",
                                style: theme.textTheme.bodySmall?.copyWith(
                                  color: theme.hintColor.withOpacity(0.2),
                                  fontWeight: FontWeight.normal,
                                ),
                              ),
                            )
                          : SizedBox.shrink(),

                  /// PAGINATION
                  Obx(() {
                    if (widget.isSearch.isTrue || widget.isFilter.isTrue) {
                      return SizedBox.shrink();
                    }
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.chevron_left),
                          onPressed: widget.currentPage.value > 1
                              ? widget.onPrevPage
                              : null,
                        ),
                        Text(
                          "${widget.currentPage.value} / ${widget.totalPage.value}",
                          style: theme.textTheme.bodyMedium,
                        ),
                        IconButton(
                          icon: const Icon(Icons.chevron_right),
                          onPressed:
                              widget.currentPage.value < widget.totalPage.value
                                  ? widget.onNextPage
                                  : null,
                        ),
                      ],
                    );
                  }),
                ],
              );
            }),
          ),
        ),
      ),
    );
  }
}

class _HeaderCell extends StatelessWidget {
  final String text;
  final int flex;
  const _HeaderCell(this.text, {required this.flex});
  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Text(text, style: const TextStyle(fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class NextPageIntent extends Intent {
  const NextPageIntent();
}

class PrevPageIntent extends Intent {
  const PrevPageIntent();
}

class AddIntent extends Intent {
  const AddIntent();
}

class SearchIntent extends Intent {
  const SearchIntent();
}

class FilterActionBar extends StatelessWidget {
  final RxBool isFilter;
  final RxInt countFilter;
  final VoidCallback onFilter;
  final VoidCallback onResetFilter;
  final bool isSmall;

  const FilterActionBar({
    super.key,
    required this.isFilter,
    required this.countFilter,
    required this.onFilter,
    required this.onResetFilter,
    this.isSmall = false,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Tooltip(
                message: "Filter",
                child: _ActionButton(
                  icon: Icons.filter_alt_outlined,
                  label: 'Filter',
                  onPressed: onFilter,
                ),
              ),
              if (countFilter.value > 0)
                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      "${countFilter.value}",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (isFilter.value) ...[
            const SizedBox(width: 8),
            Tooltip(
              message: "Reset",
              child: _ActionButton(
                icon: Icons.refresh,
                label: "Reset",
                onPressed: onResetFilter,
              ),
            ),
          ]
        ],
      );
    });
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String? label;
  final VoidCallback onPressed;

  const _ActionButton({
    required this.icon,
    this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    if (HomeController.isLarge.value) {
      return OutlinedButton.icon(
        icon: Icon(icon, size: 18),
        label: label != null ? Text(label!) : const SizedBox.shrink(),
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: theme.colorScheme.primary,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          minimumSize: const Size(36, 36),
          side: BorderSide(
            color: theme.dividerColor.withOpacity(isDark ? 0.4 : 0.2),
          ),
        ),
      );
    } else {
      return Tooltip(
        message: label ?? "",
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: theme.colorScheme.primary,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            minimumSize: const Size(36, 36),
            side: BorderSide(
              color: theme.dividerColor.withOpacity(isDark ? 0.4 : 0.2),
            ),
          ),
          child: Icon(icon, size: 18),
        ),
      );
    }
  }
}
