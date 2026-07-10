import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_success_dialog.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_text_field.dart';
import 'package:customerportal/views/enquiry/model/enquiry_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class EnquirySubmitUi extends StatefulWidget {
  final VoidCallback onSuccessNavigateHome;
  const EnquirySubmitUi({super.key, required this.onSuccessNavigateHome});

  @override
  State<EnquirySubmitUi> createState() => _EnquirySubmitUiState();
}

class _EnquirySubmitUiState extends State<EnquirySubmitUi> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController reasonCtrl = TextEditingController();
  final TextEditingController descriptionCtrl = TextEditingController();

  String? selectedEnquiryType; // Sale / Service

  @override
  void dispose() {
    reasonCtrl.dispose();
    descriptionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enquiryProvider = context.watch<EnquiryProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(backgroundColor: AppColors.background, elevation: 0),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: ScreenUtils.w(20)),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: ScreenUtils.h(10)),

              /// Illustration
              Image.asset(
                'assets/images/submit_enquiry.png',
                height: ScreenUtils.h(200),
              ),

              SizedBox(height: ScreenUtils.h(16)),

              /// Title
              Text(
                "WE’RE HERE TO HELP YOU",
                style: TextStyle(
                  fontSize: ScreenUtils.sp(18),
                  fontWeight: FontWeight.w700,
                ),
              ),

              SizedBox(height: ScreenUtils.h(6)),

              /// Subtitle
              Text(
                "Fill out the form below and we'll get back to you soon.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: ScreenUtils.sp(14),
                  color: AppColors.textSecondary,
                ),
              ),

              SizedBox(height: ScreenUtils.h(24)),

              /// Reason
              AppTextField(
                controller: reasonCtrl,
                hint: 'What is your enquiry about? *',
                validator: (v) =>
                    v == null || v.isEmpty ? 'Enquiry name is required' : null,
              ),

              SizedBox(height: ScreenUtils.h(14)),

              /// Enquiry Type Dropdown
              _enquiryTypeDropdown(),

              SizedBox(height: ScreenUtils.h(14)),

              /// Description
              AppTextField(
                controller: descriptionCtrl,
                hint: 'Type your enquiry details *',
                maxLines: 4,
                validator: (v) =>
                    v == null || v.isEmpty ? 'Description is required' : null,
              ),

              SizedBox(height: ScreenUtils.h(30)),

              /// Submit Button (CONNECTED TO API)
              AppPrimaryButton(
                title: 'Submit',
                isLoading: enquiryProvider.isLoading,
                onTap: () => _onSubmit(enquiryProvider),
              ),

              SizedBox(height: ScreenUtils.h(20)),
            ],
          ),
        ),
      ),
    );
  }

  // 🔽 Dropdown UI
  Widget _enquiryTypeDropdown() {
    return GestureDetector(
      onTap: _openEnquiryTypeSheet,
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
              selectedEnquiryType ?? 'Select Enquiry Type',
              style: TextStyle(
                fontSize: ScreenUtils.sp(14),
                color: selectedEnquiryType == null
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

  // 📋 Bottom Sheet
  Future<void> _openEnquiryTypeSheet() async {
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
            _buildOption('Sale'),
            _buildOption('Service'),
            SizedBox(height: ScreenUtils.h(20)),
          ],
        );
      },
    );

    if (value != null) {
      setState(() => selectedEnquiryType = value);
    }
  }

  Widget _buildOption(String value) {
    return ListTile(
      title: Text(
        value,
        style: TextStyle(
          fontSize: ScreenUtils.sp(16),
          fontWeight: FontWeight.w600,
        ),
      ),
      onTap: () => Navigator.pop(context, value),
    );
  }

  // 🚀 Submit (CONFIRMED BY API)
  Future<void> _onSubmit(EnquiryProvider provider) async {
    if (!_formKey.currentState!.validate()) {
      return; // ❌ stop if validation fails
    }
    final success = await provider.submitEnquiry(
      name: reasonCtrl.text.trim(),
      enquiryType: selectedEnquiryType!,
      description: descriptionCtrl.text.trim(),
    );

    if (!mounted) return;

    if (success) {
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => AppSuccessDialog(
          title: 'Enquiry Submitted Successfully',
          message: '',
          primaryButtonText: 'Close',
          onPrimaryTap: () {
            Navigator.pop(context); // close dialog only
          },
        ),
      );

      // ✅ RESET FORM AFTER DIALOG CLOSES
      reasonCtrl.clear();
      descriptionCtrl.clear();
      setState(() {
        selectedEnquiryType = null;
      });

      // 🔥 SWITCH TO HOME TAB
      widget.onSuccessNavigateHome();
    }
  }
}
