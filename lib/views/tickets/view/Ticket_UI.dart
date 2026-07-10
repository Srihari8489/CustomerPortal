import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_primary_button.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_ticket_card.dart';
import 'package:customerportal/core/widgets/resuable_designs/info_dialog.dart';
import 'package:customerportal/views/tickets/controller/ticket_provider.dart';
import 'package:customerportal/views/tickets/view/create_ticket_ui.dart';
import 'package:flutter/material.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:provider/provider.dart';

class TicketUi extends StatefulWidget {
  const TicketUi({super.key});

  @override
  State<TicketUi> createState() => _TicketUiState();
}

class _TicketUiState extends State<TicketUi>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appState = context.read<AppState>();
      context.read<TicketProvider>().loadTickets(
        clientId: appState.currentUser!.id,
      );
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TicketProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: ScreenUtils.w(20)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 10),

                      /// HEADER TEXT
                      const Text(
                        'CREATE A SUPPORT TICKET!',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                        ),
                      ),
                      Text(
                        'Create a ticket to get timely support from our team.',
                        style: TextStyle(
                          fontSize: ScreenUtils.sp(14),
                          color: AppColors.textSecondary,
                        ),
                      ),

                      SizedBox(height: ScreenUtils.h(20)),

                      /// IMAGE
                      Center(
                        child: Image.asset(
                          'assets/images/create_ticket.png',
                          height: ScreenUtils.h(150),
                        ),
                      ),

                      SizedBox(height: ScreenUtils.h(24)),

                      /// CREATE BUTTON
                      AppPrimaryButton(
                        title: 'Create Ticket',
                        onTap: () async {
                          final result = await Navigator.push<bool>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CreateTicketUi(),
                            ),
                          );

                          if (result == true) {
                            final appState = context.read<AppState>();
                            context.read<TicketProvider>().loadTickets(
                              clientId: appState.currentUser!.id,
                            );
                          }
                        },
                      ),

                      SizedBox(height: ScreenUtils.h(16)),
                    ],
                  ),
                ),
              ),

              /// 🔥 STICKY TAB BAR
              SliverPersistentHeader(
                pinned: true,
                delegate: _TabBarDelegate(
                  TabBar(
                    controller: _tabController,
                    indicatorColor: AppColors.primary,
                    labelColor: AppColors.primary,
                    unselectedLabelColor: AppColors.textSecondary,
                    tabs: const [
                      Tab(text: 'Recent Tickets'),
                      Tab(text: 'History'),
                    ],
                  ),
                ),
              ),
            ];
          },

          /// TAB CONTENT
          body: Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : provider.errorMessage != null
                ? Center(child: Text(provider.errorMessage!))
                : TabBarView(
                    controller: _tabController,
                    children: [
                      _TicketList(tickets: provider.recentTickets),
                      _TicketList(tickets: provider.historyTickets),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

/// 🔹 REUSABLE LIST
class _TicketList extends StatelessWidget {
  final List tickets;

  const _TicketList({required this.tickets});

  String formatDate(dynamic date) {
    if (date == null) return '-';

    if (date is DateTime) {
      final localDate = date.toLocal();

      final day = localDate.day.toString().padLeft(2, '0');
      final month = localDate.month.toString().padLeft(2, '0');
      final year = localDate.year;

      final hour = localDate.hour % 12 == 0 ? 12 : localDate.hour % 12;
      final minute = localDate.minute.toString().padLeft(2, '0');
      final period = localDate.hour >= 12 ? 'PM' : 'AM';

      return "$day-$month-$year , $hour:$minute $period";
    }

    return date.toString();
  }

  String statusText(bool? status) {
    if (status == null) return '-';
    return status ? 'Active' : 'Inactive';
  }

  String safeMobile(List assignedTo) {
    if (assignedTo.isEmpty) return '';
    final mobile = assignedTo.first.mobileNumber;
    return mobile.isNotEmpty ? mobile : '';
  }

  @override
  Widget build(BuildContext context) {
    if (tickets.isEmpty) {
      return const Center(child: Text('No tickets found'));
    }

    return ListView.separated(
      itemCount: tickets.length,
      separatorBuilder: (_, __) => SizedBox(height: ScreenUtils.h(0)),
      itemBuilder: (context, index) {
        final ticket = tickets[index];

        return AppTicketCard(
          priority: ticket.priority,
          ticketId: ticket.customId,
          title: ticket.name,
          type: ticket.ticketType,
          status: ticket.status,
          contactName: ticket.assignedTo.isNotEmpty
              ? ticket.assignedTo.first.fullName
              : '-',
          mobileNumber:
              ticket.assignedTo.isNotEmpty &&
                  ticket.assignedTo.first.mobileNumber.isNotEmpty
              ? ticket.assignedTo.first.mobileNumber.first
              : '',
          onTap: () {
            debugPrint("CARD PRESSED");
            showTicketDetailsDialog(
              context: context,
              title: ticket.name ?? '-',
              description: ticket.description ?? 'No description available',
              ticketNo: ticket.customId ?? '-',
              status: ticket.status,
              type: ticket.ticketType ?? '-',
              contact: ticket.assignedTo.isNotEmpty
                  ? ticket.assignedTo.first.fullName
                  : '-',
              createdDate: formatDate(ticket.createdAt),
              updatedDate: formatDate(ticket.updatedAt),
            );
          },
        );
      },
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _TabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: AppColors.background, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) {
    return false;
  }
}
