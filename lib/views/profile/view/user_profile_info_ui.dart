import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/views/auth/data/user_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// =======================
/// PROFILE FIELD
/// =======================
class ProfileField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final TextInputType keyboardType;

  const ProfileField({
    super.key,
    required this.label,
    required this.controller,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
            fontWeight: FontWeight.w500,
          ),
        ),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: const InputDecoration(
            border: InputBorder.none,
            isDense: true,
            contentPadding: EdgeInsets.symmetric(vertical: 8),
          ),
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
        ),
        const Divider(height: 1),
        const SizedBox(height: 18),
      ],
    );
  }
}

/// =======================
/// USER PROFILE UI
/// =======================
class UserProfileUi extends StatefulWidget {
  const UserProfileUi({super.key});

  @override
  State<UserProfileUi> createState() => _UserProfileUiState();
}

class _UserProfileUiState extends State<UserProfileUi> {
  late TextEditingController firstNameCtrl;
  late TextEditingController lastNameCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController mobileCtrl;
  late TextEditingController addr1Ctrl;
  late TextEditingController addr2Ctrl;
  late TextEditingController cityCtrl;
  late TextEditingController stateCtrl;
  late TextEditingController pinCtrl;
  late TextEditingController countryCtrl;

  @override
  void initState() {
    super.initState();

    final user = context.read<AppState>().currentUser;

    firstNameCtrl = TextEditingController(text: user?.name ?? '');
    lastNameCtrl = TextEditingController(text: user?.name ?? '');
    emailCtrl = TextEditingController(text: user?.nickName ?? '');
    mobileCtrl = TextEditingController(text: user?.nickName ?? '');
    addr1Ctrl = TextEditingController(text: user?.nickName ?? '');
    addr2Ctrl = TextEditingController(text: user?.nickName ?? '');
    cityCtrl = TextEditingController(text: user?.nickName ?? '');
    stateCtrl = TextEditingController(text: user?.nickName ?? '');
    pinCtrl = TextEditingController(text: user?.nickName ?? '');
    countryCtrl = TextEditingController(text: user?.nickName ?? '');
  }

  @override
  void dispose() {
    firstNameCtrl.dispose();
    lastNameCtrl.dispose();
    emailCtrl.dispose();
    mobileCtrl.dispose();
    addr1Ctrl.dispose();
    addr2Ctrl.dispose();
    cityCtrl.dispose();
    stateCtrl.dispose();
    pinCtrl.dispose();
    countryCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select<AppState, UserModel?>(
      (state) => state.currentUser,
    );

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        title: const Text('User Information'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProfileField(label: 'First Name', controller: firstNameCtrl),
            ProfileField(label: 'Last Name', controller: lastNameCtrl),
            ProfileField(
              label: 'Email',
              controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
            ),
            ProfileField(
              label: 'Mobile',
              controller: mobileCtrl,
              keyboardType: TextInputType.phone,
            ),
            ProfileField(label: 'Address Line 1', controller: addr1Ctrl),
            ProfileField(label: 'Address Line 2', controller: addr2Ctrl),
            ProfileField(label: 'City', controller: cityCtrl),
            ProfileField(label: 'State', controller: stateCtrl),
            ProfileField(
              label: 'Pincode',
              controller: pinCtrl,
              keyboardType: TextInputType.number,
            ),
            ProfileField(label: 'Country', controller: countryCtrl),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
