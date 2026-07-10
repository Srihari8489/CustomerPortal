import 'package:customerportal/core/utils/No_assets.dart';
import 'package:customerportal/core/utils/icon_mapper.dart';
import 'package:customerportal/core/utils/nav_to_qr.dart';
import 'package:customerportal/core/utils/random_color.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_asset_card.dart';
import 'package:customerportal/views/asset_entry/view/asset_entry_list_ui.dart';
import 'package:customerportal/views/asset_profile/model/asset_profile_model.dart';
import 'package:customerportal/views/asset_profile/model/asset_profile_repository.dart';
import 'package:customerportal/views/asset_profile/controller/asset_profile_provider.dart';
import 'package:customerportal/views/asset_profile/view/add_asset_profile_ui.dart';
import 'package:customerportal/views/asset_profile/view/assets_header.dart';
import 'package:flutter/material.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:customerportal/app/app_state.dart';

class AssetProfileUi extends StatefulWidget {
  const AssetProfileUi({super.key});

  @override
  State<AssetProfileUi> createState() => _AssetProfileUiState();
}

class _AssetProfileUiState extends State<AssetProfileUi> {
  String _searchQuery = '';
  bool _isSearching = false;
  final TextEditingController _searchCtrl = TextEditingController();
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appState = context.read<AppState>();
      context.read<AssetProfileProvider>().fetchAssetProfiles(
        clientId: appState.currentUser!.id, // ✅ FIXED
      );
    });
  }

  List<AssetProfileModel> _filteredEntries(List<AssetProfileModel> entries) {
    final q = _searchQuery.trim().toLowerCase();
    if (q.isEmpty) return entries;

    return entries.where((e) {
      final product = e.assetProduct.toLowerCase();
      return product.contains(q);
    }).toList();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AssetProfileProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                /// NORMAL HEADER
                if (!_isSearching) const AssetsHeader(),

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
                                hintText: 'Search asset profile...',
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: ScreenUtils.w(16),
                                  vertical: ScreenUtils.h(10),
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
                                _searchCtrl.clear();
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
                    right: 50,
                    top: 20,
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
              ],
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 60),
                  child: Text(
                    'All your assets, organized for quick access.',
                    style: TextStyle(
                      fontSize: ScreenUtils.sp(14),
                      color: AppColors.textSecondary,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Expanded(child: _buildBody(provider)),
            SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(AssetProfileProvider provider) {
    final filtered = _filteredEntries(provider.profiles);
    if (provider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (provider.errorMessage != null) {
      return Center(child: Text(provider.errorMessage!));
    }

    if (provider.profiles.isEmpty) {
      return Center(
        child: NoAssets(
          onCreate: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AddAssetProfileUi()),
            );

            if (result == true) {
              final appState = context.read<AppState>();
              context.read<AssetProfileProvider>().fetchAssetProfiles(
                clientId: appState.currentUser!.id,
              );
            }
          },
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: ScreenUtils.w(16)),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final item = filtered[index];
        final count = provider.getAssetCount(item.id);
        final date = item.updatedAt.toLocal();

        final formattedDate =
            '${date.day.toString().padLeft(2, '0')}-'
            '${date.month.toString().padLeft(2, '0')}-'
            '${date.year}';
        return AppAssetCard(
          title: item.assetProduct,
          subtitle: item.description,
          assetCountText: count,
          icon: buildIcon(item.icon),
          accentColor: pickAssetColorById(item.id),
          lastUpdateText: formattedDate,

          /// ✅ OPEN ASSET ENTRIES
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AssetEntryListUi(
                  profileId: item.id,
                  assetName: item.assetProduct,
                ),
              ),
            );
          },

          /// ✏️ EDIT ASSET PROFILE
          onEdit: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => AddAssetProfileUi(asset: item)),
            );

            if (result == true) {
              final appState = context.read<AppState>();
              context.read<AssetProfileProvider>().fetchAssetProfiles(
                clientId: appState.currentUser!.id,
              );
            }
          },

          onDownload: () async {
            try {
              final repo = AssetProfileRepository();
              final file = await repo.generateQrPdf();

              AppSnackBar.showDownloadSuccess(
                context,
                message: "QR PDF downloaded",
                filePath: file.path,
              );
            } catch (e) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("Failed: $e")));
            }
          },
        );
      },
    );
  }

  Widget buildIcon(String iconKey) {
    final iconData = IconMapper.get(iconKey);

    return SizedBox(
      width: 22,
      height: 22,
      child: Center(
        child: iconData != null
            ? Icon(iconData, size: 30, color: Colors.white)
            : Padding(
                padding: const EdgeInsets.all(10),
                child: Image.asset(
                  'assets/icons/backup.png',
                  fit: BoxFit.contain, // 🔑 IMPORTANT
                ),
              ),
      ),
    );
  }
}
