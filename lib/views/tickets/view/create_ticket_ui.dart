import 'dart:io';

import 'package:customerportal/core/network/api_endpoints.dart';
import 'package:customerportal/core/network/dio_client.dart';
import 'package:customerportal/core/network/image_upload_api.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/app_snackbar.dart';
import 'package:customerportal/core/utils/file_compressor.dart';
import 'package:customerportal/core/utils/scanner/qr_scanner_ui.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_success_dialog.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_text_field.dart';
import 'package:customerportal/views/asset_entry/model/asset_entry_model.dart';
import 'package:customerportal/views/asset_entry/controller/asset_entry_provider.dart';
import 'package:customerportal/views/tickets/model/add_ticket_model.dart';
import 'package:customerportal/views/tickets/controller/ticket_provider.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CreateTicketUi extends StatefulWidget {
  const CreateTicketUi({super.key});

  @override
  State<CreateTicketUi> createState() => _CreateTicketUiState();
}

class _CreateTicketUiState extends State<CreateTicketUi> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AssetEntryProvider>().loadAssets(clientId: '');
    });
  }

  final _formKey = GlobalKey<FormState>();

  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();

  String? selectedTicketType;
  String? selectedSoftwareService;
  AssetEntryModel? selectedHardwareAsset;
  File? selectedImage;
  final List<String> attachments = [];
  bool isUploading = false;

  final ticketTypes = ['Hardware', 'Software'];

  final softwareServices = [
    'Web Application',
    'Web Development',
    'Design',
    'Ecommerce',
  ];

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

  @override
  void dispose() {
    titleCtrl.dispose();
    descCtrl.dispose();
    super.dispose();
  }

  /* ---------------- BOTTOM SHEETS ---------------- */

  Future<void> _openTicketTypeSheet() async {
    final value = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.white,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ScreenUtils.r(20)),
        ),
      ),
      builder: (_) => SafeArea(
        child: SizedBox(
          width: double.infinity,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _sheetHeader('Select Ticket Type'),
              _buildSheetOption('Hardware'),
              _buildSheetOption('Software'),
              SizedBox(height: ScreenUtils.h(20)),
            ],
          ),
        ),
      ),
    );

    if (value != null && mounted) {
      setState(() {
        selectedTicketType = value;
        selectedHardwareAsset = null;
        selectedSoftwareService = null;
      });
    }
  }

  Future<void> _openHardwareAssetSheet() async {
    final assetProvider = context.read<AssetEntryProvider>();

    final value = await showModalBottomSheet<AssetEntryModel>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ScreenUtils.r(20)),
        ),
      ),
      builder: (_) => _SearchableSheet<AssetEntryModel>(
        title: 'Select Hardware Entry',
        items: assetProvider.entries,
        itemLabel: (e) => e.entryId,
        onSelect: (e) => Navigator.pop(context, e),
      ),
    );

    if (value != null && mounted) {
      setState(() => selectedHardwareAsset = value);
    }
  }

  Future<void> _openSoftwareServiceSheet() async {
    final value = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(ScreenUtils.r(20)),
        ),
      ),
      builder: (_) => _SearchableSheet<String>(
        title: 'Select Software Service',
        items: softwareServices,
        itemLabel: (e) => e,
        onSelect: (e) => Navigator.pop(context, e),
      ),
    );

    if (value != null && mounted) {
      setState(() => selectedSoftwareService = value);
    }
  }

  /* ---------------- QR SCAN ---------------- */

  Future<void> _scanQrAndSelectProduct() async {
    final scannedValue = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => const QrScannerUi()),
    );

    if (scannedValue == null || scannedValue.trim().isEmpty) return;

    final normalizedQr = scannedValue.trim().toLowerCase().replaceAll(
      RegExp(r'\s+'),
      '',
    );

    final assets = context.read<AssetEntryProvider>().entries;

    try {
      final matchedAsset = assets.firstWhere(
        (asset) =>
            asset.entryId.toLowerCase() == normalizedQr ||
            asset.serialNumber.toLowerCase() == normalizedQr ||
            asset.modelNumber.toLowerCase() == normalizedQr,
      );

      setState(() {
        selectedTicketType = 'Hardware';
        selectedHardwareAsset = matchedAsset;
        selectedSoftwareService = null;
      });

      AppTopSnackbar.show(
        context,
        message: 'Hardware selected: ${matchedAsset.entryId}',
      );
    } catch (_) {
      AppTopSnackbar.show(context, message: 'No matching hardware found');
    }
  }

  /* ---------------- SUBMIT ---------------- */

  Future<void> _submitTicket() async {
    if (!_formKey.currentState!.validate()) return;

    final ticketProvider = context.read<TicketProvider>();

    final model = TicketModel(
      title: titleCtrl.text.trim(),
      description: descCtrl.text.trim(),
      ticketType: selectedTicketType,
      subModule: selectedTicketType == 'Software'
          ? selectedSoftwareService
          : selectedHardwareAsset?.id,
      attachments: attachments,
    );

    final success = await ticketProvider.createTicket(model);

    if (success && mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AppSuccessDialog(
          title: 'Ticket Created',
          message: 'Your support ticket has been submitted successfully.',
          primaryButtonText: 'Close',
          onPrimaryTap: () {
            Navigator.pop(context);
            Navigator.pop(context, true);
          },
        ),
      );
    }
  }

  /* ---------------- UI ---------------- */

  @override
  Widget build(BuildContext context) {
    final ticketProvider = context.watch<TicketProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: const BackButton(),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: ScreenUtils.w(20)),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(height: ScreenUtils.h(10)),
              InkWell(
                onTap: _scanQrAndSelectProduct,
                child: Image.asset(
                  'assets/images/qr_code.png',
                  height: ScreenUtils.h(140),
                ),
              ),
              SizedBox(height: ScreenUtils.h(16)),
              Text(
                'CREATE A SUPPORT TICKET',
                style: TextStyle(
                  fontSize: ScreenUtils.sp(18),
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: ScreenUtils.h(20)),
              _dropdownField(
                selectedTicketType ?? 'Select Ticket Type',
                _openTicketTypeSheet,
              ),
              SizedBox(height: ScreenUtils.h(14)),
              if (selectedTicketType == 'Hardware')
                Column(
                  children: [
                    _dropdownField(
                      selectedHardwareAsset?.entryId ?? 'Select Hardware Entry',
                      _openHardwareAssetSheet,
                    ),
                    SizedBox(height: ScreenUtils.h(14)),
                  ],
                ),
              if (selectedTicketType == 'Software')
                Column(
                  children: [
                    _dropdownField(
                      selectedSoftwareService ?? 'Select Software Service',
                      _openSoftwareServiceSheet,
                    ),
                    SizedBox(height: ScreenUtils.h(14)),
                  ],
                ),

              AppTextField(
                controller: titleCtrl,
                hint: 'Reason For Ticket *',
                validator: (v) =>
                    v == null || v.isEmpty ? 'Reason is required' : null,
              ),
              SizedBox(height: ScreenUtils.h(14)),
              AppTextField(
                controller: descCtrl,
                hint: 'Describe your ticket issue *',
                maxLines: 4,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Description is  required' : null,
              ),
              SizedBox(height: ScreenUtils.h(14)),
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
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      GestureDetector(
                        onTap: isUploading ? null : _pickFile,
                        child: Container(
                          width: 50,
                          height: 50,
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
                ],
              ),
              const SizedBox(height: 20),

              SizedBox(height: ScreenUtils.h(14)),
              AppPrimaryButton(
                title: 'Submit Ticket',
                isLoading: ticketProvider.isLoading,
                onTap: _submitTicket,
              ),
              SizedBox(height: ScreenUtils.h(20)),
            ],
          ),
        ),
      ),
    );
  }

  /* ---------------- HELPERS ---------------- */

  Widget _dropdownField(String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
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
            Expanded(
              child: Text(
                text,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: ScreenUtils.sp(14),
                  color: text.startsWith('Select')
                      ? AppColors.textSecondary
                      : Colors.black,
                ),
              ),
            ),
            Icon(Icons.keyboard_arrow_down, color: AppColors.textSecondary),
          ],
        ),
      ),
    );
  }

  Widget _sheetHeader(String title) {
    return Column(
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
          title,
          style: TextStyle(
            fontSize: ScreenUtils.sp(16),
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: ScreenUtils.h(20)),
      ],
    );
  }

  Widget _buildSheetOption(String value) {
    return InkWell(
      onTap: () => Navigator.pop(context, value),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: ScreenUtils.w(20),
          vertical: ScreenUtils.h(14),
        ),
        child: Text(
          value,
          style: TextStyle(
            fontSize: ScreenUtils.sp(15),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

/* ---------------- SEARCHABLE SHEET (MOVED OUT) ---------------- */

class _SearchableSheet<T> extends StatefulWidget {
  final String title;
  final List<T> items;
  final String Function(T) itemLabel;
  final void Function(T) onSelect;

  const _SearchableSheet({
    required this.title,
    required this.items,
    required this.itemLabel,
    required this.onSelect,
  });

  @override
  State<_SearchableSheet<T>> createState() => _SearchableSheetState<T>();
}

class _SearchableSheetState<T> extends State<_SearchableSheet<T>> {
  final TextEditingController _searchCtrl = TextEditingController();
  late List<T> _filtered;

  @override
  void initState() {
    super.initState();
    _filtered = widget.items;
  }

  void _filter(String query) {
    setState(() {
      _filtered = widget.items
          .where(
            (e) =>
                widget.itemLabel(e).toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      child: Column(
        children: [
          _sheetHeader(context, widget.title),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: ScreenUtils.w(16)),
            child: TextField(
              controller: _searchCtrl,
              onChanged: _filter,
              decoration: InputDecoration(
                hintText: 'Search...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                isDense: true,
              ),
            ),
          ),
          SizedBox(height: ScreenUtils.h(10)),
          Expanded(
            child: _filtered.isEmpty
                ? const Center(child: Text('No results found'))
                : ListView.separated(
                    itemCount: _filtered.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final item = _filtered[index];
                      return ListTile(
                        title: Text(widget.itemLabel(item)),
                        onTap: () => widget.onSelect(item),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _sheetHeader(BuildContext context, String title) {
    return Column(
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
          title,
          style: TextStyle(
            fontSize: ScreenUtils.sp(16),
            fontWeight: FontWeight.w700,
          ),
        ),
        SizedBox(height: ScreenUtils.h(20)),
      ],
    );
  }
}
