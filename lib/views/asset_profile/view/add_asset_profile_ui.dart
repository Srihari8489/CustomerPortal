import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/icon_mapper.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_success_dialog.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_text_field.dart';
import 'package:customerportal/views/asset_profile/model/asset_profile_model.dart';
import 'package:customerportal/views/asset_profile/model/create_asset_profile_model.dart';
import 'package:customerportal/views/asset_profile/controller/asset_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AddAssetProfileUi extends StatefulWidget {
  final AssetProfileModel? asset;
  const AddAssetProfileUi({super.key, this.asset});

  @override
  State<AddAssetProfileUi> createState() => _AddAssetProfileUiState();
}

class _AddAssetProfileUiState extends State<AddAssetProfileUi> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController assetNameCtrl = TextEditingController();
  final TextEditingController descriptionCtrl = TextEditingController();

  String? selectedIconKey;
  String? iconErrorText;

  @override
  void initState() {
    super.initState();

    if (widget.asset != null) {
      assetNameCtrl.text = widget.asset!.assetProduct;
      descriptionCtrl.text = widget.asset!.description;
      selectedIconKey = widget.asset!.icon;
    }
  }

  Future<void> openIconPicker() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => const _IconBottomSheet(),
    );

    if (selected != null) {
      setState(() {
        selectedIconKey = selected;
      });

      // 🔥 FORCE FORM TO REVALIDATE
      _formKey.currentState?.validate();
    }
  }

  @override
  void dispose() {
    assetNameCtrl.dispose();
    descriptionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AssetProfileProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          widget.asset == null ? 'Add Asset Profile' : 'Update Asset Profile',
        ),
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: ScreenUtils.w(20)),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: ScreenUtils.h(20)),

              /// Asset Name
              AppTextField(
                controller: assetNameCtrl,
                hint: 'Client Asset Profile *',
                validator: (v) =>
                    v == null || v.isEmpty ? 'Asset Product is required' : null,
              ),

              SizedBox(height: ScreenUtils.h(16)),

              /// Description
              AppTextField(
                controller: descriptionCtrl,
                hint: 'Description',
                maxLines: 4,
              ),

              SizedBox(height: ScreenUtils.h(16)),

              /// Icon Selector
              Text(
                'Asset Icon',
                style: TextStyle(
                  fontSize: ScreenUtils.sp(14),
                  fontWeight: FontWeight.w600,
                ),
              ),

              SizedBox(height: ScreenUtils.h(8)),

              FormField<String>(
                validator: (_) {
                  if (selectedIconKey == null || selectedIconKey!.isEmpty) {
                    return 'Icon is required';
                  }
                  return null;
                },
                builder: (state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      InkWell(
                        onTap: openIconPicker,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: state.hasError
                                  ? Colors.red
                                  : Colors.grey.shade300,
                            ),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                selectedIconKey == null
                                    ? Icons.category_outlined
                                    : IconMapper.get(selectedIconKey!),
                                color: state.hasError
                                    ? Colors.red
                                    : AppColors.textSecondary,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                selectedIconKey ?? 'Choose icon...*',
                                style: TextStyle(
                                  color: selectedIconKey == null
                                      ? AppColors.textSecondary
                                      : AppColors.textPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // 🔴 ERROR MESSAGE (AUTO)
                      if (state.hasError) ...[
                        const SizedBox(height: 6),
                        Text(
                          state.errorText!,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ],
                  );
                },
              ),

              SizedBox(height: ScreenUtils.h(30)),

              /// Submit Button
              AppPrimaryButton(
                title: widget.asset == null
                    ? 'Create Asset Profile'
                    : 'Update Asset Profile',
                isLoading: provider.isLoading,
                onTap: () => _submit(provider),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// ICON PICKER

  Widget iconSelector() {
    final iconKeys = IconMapper.iconKeys;

    return SizedBox(
      height: 220, // 🔥 controls scroll area height
      child: GridView.builder(
        padding: const EdgeInsets.all(8),
        physics: const BouncingScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 6, // 🔥 more icons per row
          mainAxisSpacing: 8,
          crossAxisSpacing: 8,
          childAspectRatio: 1,
        ),
        itemCount: iconKeys.length,
        itemBuilder: (context, index) {
          final key = iconKeys[index];
          final isSelected = key == selectedIconKey;

          return GestureDetector(
            onTap: () {
              setState(() => selectedIconKey = key);
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.primary.withOpacity(0.12)
                    : Colors.white,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: isSelected ? AppColors.primary : Colors.grey.shade300,
                ),
              ),
              child: Center(
                child: Icon(
                  IconMapper.get(key),
                  size: 18, // 🔥 reduced size
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  /// SUBMIT LOGIC
  Future<void> _submit(AssetProfileProvider provider) async {
    final appState = context.read<AppState>();
    final isEdit = widget.asset != null;

    if (!_formKey.currentState!.validate()) {
      return; // ❌ stop if validation fails
    }

    bool success;

    if (isEdit) {
      /// 🔄 UPDATE FLOW
      final updated = widget.asset!.copyWith(
        assetProduct: assetNameCtrl.text.trim(),
        description: descriptionCtrl.text.trim(),
        icon: selectedIconKey!,
      );

      success = await provider.updateAsset(updated);
    } else {
      /// ➕ ADD FLOW
      final model = CreateAssetProfileModel(
        assetProduct: assetNameCtrl.text.trim(),
        description: descriptionCtrl.text.trim(),
        icon: selectedIconKey!,
        clientId: appState.currentUser!.id,
      );

      success = await provider.addAsset(model);
    }

    if (!mounted) return;

    if (success) {
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AppSuccessDialog(
          title: isEdit ? 'Asset Profile Updated' : 'Asset Profile Created',
          message: '',
          primaryButtonText: 'OK',
          onPrimaryTap: () {
            Navigator.pop(context); // close dialog
          },
        ),
      );

      Navigator.pop(context, true); // 👈 return TRUE to refresh list
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.errorMessage ?? 'Operation failed')),
      );
    }
  }
}

class _IconBottomSheet extends StatelessWidget {
  const _IconBottomSheet();

  @override
  Widget build(BuildContext context) {
    final iconKeys = IconMapper.iconKeys;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: 12),

          /// drag handle
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey.shade400,
              borderRadius: BorderRadius.circular(4),
            ),
          ),

          const SizedBox(height: 16),

          const Text(
            'Select an Icon',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 12),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: ListView.separated(
                itemCount: iconKeys.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final key = iconKeys[index];

                  return ListTile(
                    leading: Icon(
                      IconMapper.get(key),
                      size: 20,
                      color: AppColors.primary,
                    ),
                    title: Text(key, style: const TextStyle(fontSize: 14)),
                    onTap: () {
                      Navigator.pop(context, key); // 🔥 return icon key
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
