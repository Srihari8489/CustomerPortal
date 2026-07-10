import 'package:customerportal/views/enquiry/view/enquiry_submit_ui.dart';
import 'package:customerportal/views/home/view/home.dart';
import 'package:customerportal/views/profile/view/profile_screen.dart';
import 'package:customerportal/views/tickets/view/Ticket_UI.dart';
import 'package:customerportal/navigation/bottom_navigation_bar.dart';
import 'package:flutter/material.dart';

class DashboardUi extends StatefulWidget {
  final int initialIndex;
  const DashboardUi({super.key, this.initialIndex = 0});

  @override
  State<DashboardUi> createState() => _DashboardUiState();
}

class _DashboardUiState extends State<DashboardUi> {
  late int _currentIndex;
  late List<Widget> _pages;

  @override
  void initState() {
    super.initState();

    _currentIndex = widget.initialIndex;

    _pages = [
      Home(),
      TicketUi(),
      EnquirySubmitUi(onSuccessNavigateHome: () => changeTab(0)),
      ProfileScreen(),
    ];
  }

  void changeTab(int index) {
    setState(() => _currentIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: AppBottomNav(
        currentIndex: _currentIndex,
        onTap: changeTab,
      ),
    );
  }
}
