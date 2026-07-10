import 'dart:io';
import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/core/network/api_endpoints.dart';
import 'package:customerportal/core/network/dio_client.dart';
import 'package:customerportal/core/network/image_upload_api.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/file_compressor.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_success_dialog.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_text_field.dart';
import 'package:customerportal/views/brand/provider/brand_provider.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/asset_entry_model.dart';
import '../controller/asset_entry_provider.dart';

class AddAssetEntryUi extends StatefulWidget {
  final String profileId;
  final AssetEntryModel? asset;

  const AddAssetEntryUi({super.key, required this.profileId, this.asset});

  @override
  State<AddAssetEntryUi> createState() => _AddAssetEntryUiState();
}

class _AddAssetEntryUiState extends State<AddAssetEntryUi> {
  final _formKey = GlobalKey<FormState>();
  final serialCtrl = TextEditingController();
  final entryCtrl = TextEditingController();
  final modelCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  bool status = true;
  String? selectedBrandId;

  /// ✅ uploaded file NAMES only
  final List<String> attachments = [];

  bool isUploading = false;

  @override
  void initState() {
    super.initState();

    if (widget.asset != null) {
      entryCtrl.text = widget.asset!.entryId;
      serialCtrl.text = widget.asset!.serialNumber;
      modelCtrl.text = widget.asset!.modelNumber;
      descCtrl.text = widget.asset!.description;
      status = widget.asset!.status;
      selectedBrandId = widget.asset!.brandId;
      if (widget.asset?.attachments != null &&
          widget.asset!.attachments.isNotEmpty) {
        attachments.addAll(widget.asset!.attachments);
        debugPrint('EDIT attachments: ${widget.asset?.attachments}');
      }
    }

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BrandProvider>().fetchBrands();
    });
  }

  /* ---------------- FILE PICK & UPLOAD ---------------- */

  Future<void> _openBrandSheet(BrandProvider brandProvider) async {
    final value = await showModalBottomSheet<String>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ScreenUtils.r(20)),
        ),
      ),
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: ScreenUtils.h(12)),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            SizedBox(height: ScreenUtils.h(16)),
            Text(
              'Select Brand',
              style: TextStyle(
                fontSize: ScreenUtils.sp(16),
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: ScreenUtils.h(20)),

            ...brandProvider.brands.map(
              (brand) => ListTile(
                title: Text(
                  brand.name,
                  style: TextStyle(
                    fontSize: ScreenUtils.sp(15),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                onTap: () => Navigator.pop(context, brand.id),
              ),
            ),

            SizedBox(height: ScreenUtils.h(20)),
          ],
        );
      },
    );

    if (value != null && mounted) {
      setState(() => selectedBrandId = value);
    }
  }

  Future<void> _pickFile() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image);

    if (result == null || result.files.single.path == null) return;

    setState(() => isUploading = true);

    try {
      final file = File(result.files.single.path!);

      /// compress image
      final compressed = await FileCompressor.compressImage(file);

      /// upload
      final uploader = FileUploadRepository();
      final uploadedFileName = await uploader.uploadFile(compressed);
      print('📤 Uploading file: ${file.path}');
      print('📄 File exists: ${file.existsSync()}');
      print('📄 File size: ${file.lengthSync()}');

      if (uploadedFileName != null && mounted) {
        setState(() {
          attachments.add(uploadedFileName);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('File upload failed')));
    } finally {
      if (mounted) {
        setState(() => isUploading = false);
      }
    }
  }

  Future<void> downloadImageToDownloads(
    String imageUrl,
    String fileName,
  ) async {
    try {
      final dio = DioClient.instance;

      // 1️⃣ Download bytes
      final response = await dio.get<List<int>>(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );

      // 2️⃣ Use MediaStore
      final downloadsDir = Directory('/storage/emulated/0/Download');
      if (!downloadsDir.existsSync()) {
        downloadsDir.createSync(recursive: true);
      }

      final file = File('${downloadsDir.path}/$fileName');
      await file.writeAsBytes(response.data!);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Downloaded to Downloads/$fileName')),
      );
    } catch (e) {
      debugPrint('❌ DOWNLOAD ERROR: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Download failed')));
    }
  }

  /* ---------------- UI ---------------- */

  @override
  Widget build(BuildContext context) {
    final entryProvider = context.watch<AssetEntryProvider>();
    final brandProvider = context.watch<BrandProvider>();
    final appState = context.read<AppState>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: Text(widget.asset == null ? 'Add Asset' : 'Edit Asset'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppTextField(
                controller: entryCtrl,
                hint: 'Client Asset Entry ID *',
                validator: (v) => v == null || v.isEmpty
                    ? 'Client Asset Entry Id is required'
                    : null,
              ),
              const SizedBox(height: 12),

              AppTextField(
                controller: serialCtrl,
                hint: 'Serial Number *',
                validator: (v) =>
                    v == null || v.isEmpty ? 'Serial Number is required' : null,
              ),
              const SizedBox(height: 12),
              /* ---------------- BRAND ---------------- */
              brandProvider.isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : _brandDropdown(brandProvider),

              const SizedBox(height: 12),
              AppTextField(controller: modelCtrl, hint: 'Model Number'),
              const SizedBox(height: 12),

              SwitchListTile(
                title: const Text('Active Status'),
                value: status,
                onChanged: (v) => setState(() => status = v),
              ),

              const SizedBox(height: 24),

              AppTextField(controller: descCtrl, hint: 'Product Configuration'),
              const SizedBox(height: 16),

              /* ---------------- ATTACHMENTS ---------------- */
              Text(
                'Attachments',
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(height: 6),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  ...attachments.map((fileName) {
                    final normalizedFileName = fileName.contains('/')
                        ? fileName.split('/').last
                        : fileName;
                    final imageUrl =
                        '${ApiEndpoints.baseUrl}/static/uploads/images/$normalizedFileName';

                    return Stack(
                      clipBehavior: Clip.none,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            imageUrl,
                            width: 90,
                            height: 90,
                            fit: BoxFit.cover,
                            errorBuilder: (_, __, ___) {
                              return Container(
                                width: 90,
                                height: 90,
                                color: Colors.grey.shade200,
                                child: const Icon(
                                  Icons.broken_image,
                                  color: Colors.grey,
                                ),
                              );
                            },
                            loadingBuilder: (context, child, progress) {
                              if (progress == null) return child;
                              return const SizedBox(
                                width: 90,
                                height: 90,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        /// ⬇️ DOWNLOAD BUTTON
                        Positioned(
                          bottom: -6,
                          left: -6,
                          child: GestureDetector(
                            onTap: () {
                              downloadImageToDownloads(
                                imageUrl,
                                normalizedFileName,
                              );
                            },
                            child: Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black54,
                              ),
                              padding: const EdgeInsets.all(6),
                              child: const Icon(
                                Icons.download,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),

                        /// ❌ DELETE BUTTON
                        Positioned(
                          top: -6,
                          right: -6,
                          child: GestureDetector(
                            onTap: () {
                              setState(() => attachments.remove(fileName));
                            },
                            child: Container(
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.black54,
                              ),
                              padding: const EdgeInsets.all(4),
                              child: const Icon(
                                Icons.close,
                                size: 14,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  }).toList(),

                  /// ➕ Add File button
                  GestureDetector(
                    onTap: isUploading ? null : _pickFile,
                    child: Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: Center(
                        child: isUploading
                            ? const SizedBox(
                                width: 24,
                                height: 24,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.add),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),

              /* ---------------- SUBMIT ---------------- */
              AppPrimaryButton(
                title: widget.asset == null ? 'Create' : 'Update',
                isLoading: entryProvider.isLoading,
                onTap: () async {
                  if (!_formKey.currentState!.validate()) {
                    return; // ❌ stop if validation fails
                  }
                  if (isUploading) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Please wait until file upload completes',
                        ),
                      ),
                    );
                    return;
                  }

                  final isEdit = widget.asset != null;

                  final success = isEdit
                      ? await entryProvider.updateEntry(
                          entryMongoId: widget.asset!.id,
                          profileId: widget.profileId,
                          entryId: entryCtrl.text.trim(),
                          serialNumber: serialCtrl.text.trim(),
                          modelNumber: modelCtrl.text.trim(),
                          description: descCtrl.text.trim(),
                          status: status,
                          brandId: selectedBrandId,
                          attachments: attachments,
                        )
                      : await entryProvider.addEntry(
                          profileId: widget.profileId,
                          entryId: entryCtrl.text.trim(),
                          serialNumber: serialCtrl.text.trim(),
                          modelNumber: modelCtrl.text.trim(),
                          description: descCtrl.text.trim(),
                          status: status,
                          brandId: selectedBrandId,
                          clientId: appState.currentUser!.id.toString(),
                          attachments: attachments,
                        );
                  debugPrint('🔥 UPDATE SUCCESS = $success');
                  debugPrint('🔥 MOUNTED = $mounted');
                  if (success && mounted) {
                    await showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) => AppSuccessDialog(
                        title: isEdit
                            ? 'Asset Entry Updated Successfully'
                            : 'Asset Entry Created Successfully',
                        message: '',
                        primaryButtonText: 'Close',
                        onPrimaryTap: () {
                          Navigator.pop(context); // close dialog
                          // Navigate to ticket detail page
                        },
                      ),
                    );
                    Navigator.pop(context, true);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _brandDropdown(BrandProvider brandProvider) {
    final selectedBrand = selectedBrandId == null
        ? null
        : brandProvider.brands.cast().firstWhere(
            (b) => b.id == selectedBrandId,
            orElse: () => null,
          );

    return GestureDetector(
      onTap: () => _openBrandSheet(brandProvider),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: ScreenUtils.w(16),
          vertical: ScreenUtils.h(14),
        ),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(ScreenUtils.r(14)),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              selectedBrand?.name ?? 'Select Brand',
              style: TextStyle(
                fontSize: ScreenUtils.sp(14),
                color: selectedBrand == null
                    ? AppColors.textSecondary
                    : Colors.black,
              ),
            ),
            Icon(
              Icons.keyboard_arrow_down,
              size: ScreenUtils.sp(22),
              color: AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }
}
