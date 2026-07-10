import 'package:customerportal/core/utils/No_assets.dart';
import 'package:customerportal/core/utils/nav_to_qr.dart';
import 'package:customerportal/core/utils/random_color.dart';
import 'package:customerportal/core/widgets/resuable_designs/info_AssetEntry_dialog.dart';
import 'package:customerportal/views/asset_entry/model/asset_entry_repository.dart';
import 'package:customerportal/views/asset_entry/view/add_asset_entry_ui.dart';
import 'package:customerportal/views/asset_profile/controller/asset_profile_provider.dart';
import 'package:customerportal/views/brand/provider/brand_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:customerportal/views/asset_entry/controller/asset_entry_provider.dart';
import 'package:customerportal/views/asset_entry/model/asset_entry_model.dart';

class AssetEntryListUi extends StatefulWidget {
  final String profileId;
  final String assetName;

  const AssetEntryListUi({
    super.key,
    required this.profileId,
    required this.assetName,
  });

  @override
  State<AssetEntryListUi> createState() => _AssetEntryListUiState();
}

class _AssetEntryListUiState extends State<AssetEntryListUi> {
  String _searchQuery = '';
  bool? _statusFilter; // null = all, true = active, false = inactive
  bool _isSearching = false;
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appState = context.read<AppState>();
      context.read<AssetEntryProvider>().fetchEntries(
        profileId: widget.profileId,
        clientId: appState.currentUser!.id,
      );
    });
  }

  List<AssetEntryModel> _filteredEntries(List<AssetEntryModel> entries) {
    final q = _searchQuery.trim().toLowerCase();

    return entries.where((e) {
      // 🔍 SEARCH MATCH
      final matchesSearch =
          q.isEmpty ||
          e.entryId.toLowerCase().contains(q) ||
          e.serialNumber.toLowerCase().contains(q) ||
          (e.modelNumber).toLowerCase().contains(q) ||
          (e.brandName ?? '').toLowerCase().contains(q);

      // ✅ STATUS MATCH
      final matchesStatus = _statusFilter == null || e.status == _statusFilter;

      return matchesSearch && matchesStatus;
    }).toList();
  }

  void _openFilter() {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('All'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _statusFilter = null);
              },
            ),
            ListTile(
              title: const Text('Active'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _statusFilter = true);
              },
            ),
            ListTile(
              title: const Text('Inactive'),
              onTap: () {
                Navigator.pop(context);
                setState(() => _statusFilter = false);
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AssetEntryProvider>();
    final filtered = _filteredEntries(provider.entries);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                /// NORMAL HEADER
                if (!_isSearching)
                  _Header(
                    title: widget.assetName,
                    profileId: widget.profileId,
                    onFilterTap: _openFilter,
                  ),

                /// SEARCH BAR OVER HEADER
                if (_isSearching)
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: ScreenUtils.w(12),
                      vertical: ScreenUtils.h(8),
                    ),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtils.w(12),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: TextField(
                              controller: _searchCtrl,
                              autofocus: true,
                              onChanged: (value) {
                                setState(() {
                                  _searchQuery = value.toLowerCase();
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'Search asset...',
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: ScreenUtils.w(16),
                                  vertical: ScreenUtils.h(14),
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    ScreenUtils.r(14),
                                  ),
                                  borderSide: BorderSide(
                                    color: AppColors.textSecondary,
                                    width: 1.5,
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(
                                    ScreenUtils.r(14),
                                  ),
                                  borderSide: BorderSide(
                                    color: AppColors.textSecondary,
                                    width: 1.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          IconButton(
                            icon: const Icon(Icons.close),
                            onPressed: () {
                              setState(() {
                                _isSearching = false;
                                _searchQuery = '';
                                _searchCtrl.clear(); // 🔥 RESET SEARCH
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                /// SEARCH ICON
                if (!_isSearching)
                  Positioned(
                    top: 10,
                    right: 80,
                    child: IconButton(
                      icon: Image.asset(
                        'assets/icons/Search.png',
                        width: 20,
                        height: 20,
                      ),
                      onPressed: () {
                        setState(() => _isSearching = true);
                      },
                    ),
                  ),

                /// FILTER ICON
                if (!_isSearching)
                  Positioned(
                    top: 10,
                    right: 46,
                    child: IconButton(
                      icon: Image.asset(
                        'assets/icons/Filter.png',
                        width: 20,
                        height: 20,
                      ),
                      onPressed: _openFilter,
                    ),
                  ),
              ],
            ),

            Expanded(
              child: provider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : filtered.isEmpty
                  ? NoAssets(
                      onCreate: () async {
                        final result = await Navigator.push<bool>(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MultiProvider(
                              providers: [
                                ChangeNotifierProvider.value(
                                  value: context.read<AssetEntryProvider>(),
                                ),
                                ChangeNotifierProvider.value(
                                  value: context.read<BrandProvider>(),
                                ),
                              ],
                              child: AddAssetEntryUi(
                                profileId: widget.profileId,
                              ),
                            ),
                          ),
                        );

                        /// 🔥 refresh list after add
                        if (result == true) {
                          final appState = context.read<AppState>();
                          context.read<AssetEntryProvider>().fetchEntries(
                            profileId: widget
                                .profileId, // OR widget.profileId if passed
                            clientId: appState.currentUser!.id,
                          );
                        }
                      },
                    )
                  : ListView.separated(
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtils.w(16),
                        vertical: ScreenUtils.h(12),
                      ),
                      itemCount: filtered.length,
                      separatorBuilder: (_, __) =>
                          SizedBox(height: ScreenUtils.h(12)),
                      itemBuilder: (_, index) {
                        return _AssetEntryCard(
                          entry: filtered[index],
                          profileId: widget.profileId,
                          accentColor: pickAssetColorById(filtered[index].id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
/* ---------------- HEADER ---------------- */

class _Header extends StatefulWidget {
  final String title;
  final String profileId; // ✅ ADD THIS
  final VoidCallback onFilterTap;
  const _Header({
    required this.title,
    required this.profileId,
    required this.onFilterTap,
  });

  @override
  State<_Header> createState() => _HeaderState();
}

class _HeaderState extends State<_Header> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtils.w(12),
        vertical: ScreenUtils.h(8),
      ),
      child: Row(
        children: [
          IconButton(
            icon: Icon(Icons.arrow_back, size: ScreenUtils.sp(22)),
            onPressed: () => Navigator.pop(context),
          ),
          Expanded(
            child: Text(
              widget.title,
              style: TextStyle(
                fontSize: ScreenUtils.sp(18),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),

          IconButton(
            icon: Image.asset('assets/icons/add.png', width: 20, height: 20),
            onPressed: () async {
              final result = await Navigator.push<bool>(
                context,
                MaterialPageRoute(
                  builder: (_) => MultiProvider(
                    providers: [
                      ChangeNotifierProvider.value(
                        value: context.read<AssetEntryProvider>(),
                      ),
                      ChangeNotifierProvider.value(
                        value: context.read<BrandProvider>(),
                      ),
                    ],
                    child: AddAssetEntryUi(profileId: widget.profileId),
                  ),
                ),
              );

              /// 🔥 refresh list after add
              if (result == true) {
                final appState = context.read<AppState>();
                context.read<AssetEntryProvider>().fetchEntries(
                  profileId: widget.profileId, // OR widget.profileId if passed
                  clientId: appState.currentUser!.id,
                );
                // 🔥 refresh count
                context.read<AssetProfileProvider>().refreshAssetCount(
                  widget.profileId,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}

/* ---------------- CARD ---------------- */

class _AssetEntryCard extends StatelessWidget {
  final String profileId;
  final AssetEntryModel entry;
  final Color accentColor;
  const _AssetEntryCard({
    required this.entry,
    required this.profileId,
    required this.accentColor,
  });
  String statusText(bool? status) {
    if (status == null) return '-';
    return status ? 'Active' : 'Inactive';
  }

  @override
  Widget build(BuildContext context) {
    final AssetEntryRepository assetEntryRepository = AssetEntryRepository();
    return GestureDetector(
      onTap: () {
        showAssetEntryDetailsDialog(
          context: context,
          title: entry.entryId,
          assetCode: entry.assetName,
          serialNumber: entry.serialNumber,
          modelNumber: entry.modelNumber,
          brand: entry.brandName ?? '-',
          status: entry.status ? 'Active' : 'Inactive',
          attachments: entry.attachments, // if exists
        );
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            /// TOP CONTENT
            Padding(
              padding: EdgeInsets.all(ScreenUtils.w(14)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                entry.entryId,
                                style: TextStyle(
                                  fontSize: ScreenUtils.sp(16),
                                  fontWeight: FontWeight.w700,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                maxLines: 1,
                              ),
                            ),
                            _StatusBadge(active: entry.status),
                          ],
                        ),
                        SizedBox(height: ScreenUtils.h(6)),
                        Text(
                          '${entry.brandName ?? '-'} • SN-${entry.serialNumber}',
                          style: TextStyle(
                            fontSize: ScreenUtils.sp(13),
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// BOTTOM STRIP (BLUE)
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtils.w(14),
                vertical: ScreenUtils.h(10),
              ),
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(ScreenUtils.r(16)),
                  bottomRight: Radius.circular(ScreenUtils.r(16)),
                ),
              ),
              child: Row(
                children: [
                  Text(
                    '${entry.assetName}  •  ${entry.modelNumber}',
                    style: TextStyle(
                      fontSize: ScreenUtils.sp(13),
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const Spacer(),
                  InkWell(
                    onTap: () async {
                      final appState = context.read<AppState>();
                      final assetEntryProvider = context
                          .read<AssetEntryProvider>();
                      final brandProvider = context.read<BrandProvider>();

                      final result = await Navigator.push<bool>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => MultiProvider(
                            providers: [
                              ChangeNotifierProvider.value(
                                value: assetEntryProvider,
                              ),
                              ChangeNotifierProvider.value(
                                value: brandProvider,
                              ),
                            ],
                            child: AddAssetEntryUi(
                              profileId: profileId,
                              asset: entry,
                            ),
                          ),
                        ),
                      );

                      if (!context.mounted) return;

                      if (result == true) {
                        await assetEntryProvider.fetchEntries(
                          profileId: profileId,
                          clientId: appState.currentUser!.id,
                        );
                      }
                    },
                    child: Image.asset(
                      'assets/icons/pen.png',
                      width: 20,
                      height: 20,
                      color: Colors.white, // optional tint
                    ),
                  ),

                  SizedBox(width: ScreenUtils.w(25)),
                  InkWell(
                    onTap: () async {
                      try {
                        final file = await assetEntryRepository
                            .downloadQrPdfEntry(
                              entryId: entry.entryId,
                              serialNumber: entry.serialNumber,
                            );

                        if (!context.mounted) return;

                        AppSnackBar.showDownloadSuccess(
                          context,
                          message: "QR PDF downloaded",
                          filePath: file.path,
                        );
                      } catch (e) {
                        if (!context.mounted) return;

                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('QR download failed')),
                        );
                      }
                    },
                    child: Image.asset(
                      'assets/icons/download.png',
                      width: 20,
                      height: 20,
                      color: Colors.white, // optional tint
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------------- STATUS BADGE ---------------- */

class _StatusBadge extends StatelessWidget {
  final bool active;
  const _StatusBadge({required this.active});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: ScreenUtils.w(10),
        vertical: ScreenUtils.h(0),
      ),
      decoration: BoxDecoration(
        color: active ? AppColors.success : Colors.red,
        borderRadius: BorderRadius.circular(ScreenUtils.r(20)),
      ),
      child: Text(
        active ? 'Active' : 'Inactive',
        style: TextStyle(
          fontSize: ScreenUtils.sp(16),
          fontWeight: FontWeight.w400,
          color: AppColors.background,
        ),
      ),
    );
  }
}
