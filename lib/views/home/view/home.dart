import 'package:customerportal/app/app_state.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:customerportal/core/utils/no_details.dart';
import 'package:customerportal/core/utils/screen_utils.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_segmented_tabs.dart';
import 'package:customerportal/core/widgets/resuable_designs/app_ticket_card.dart';
import 'package:customerportal/core/widgets/resuable_designs/info_dialog.dart';
import 'package:customerportal/core/widgets/resuable_designs/offercard.dart';
import 'package:customerportal/core/widgets/resuable_designs/stack_carousel.dart';
import 'package:customerportal/views/asset_profile/view/asset_profile_ui.dart';
import 'package:customerportal/views/auth/data/user_model.dart';
import 'package:customerportal/views/home/controller/offer_provider.dart';
import 'package:customerportal/views/product/view/No_product.dart';
import 'package:customerportal/views/tickets/controller/ticket_provider.dart';
import 'package:customerportal/views/tickets/view/create_ticket_ui.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int selectedTab = 0;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final appState = context.read<AppState>();
      final userId = appState.currentUser?.id;

      if (userId != null) {
        context.read<TicketProvider>().loadTickets(clientId: userId);
        context.read<OfferProvider>().loadOffers(userId);
      }
    });
  }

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

  Color offerColor(String forName) {
    switch (forName.toLowerCase()) {
      case 'test':
        return const Color(0xFFE91E63);
      case 'cashew nut':
        return const Color(0xFF4CAF50);
      case 'consumables':
        return const Color(0xFFFF9800);
      default:
        return const Color(0xFF9C27B0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = context.select<AppState, UserModel?>(
      (state) => state.currentUser,
    );

    final ticketProvider = context.watch<TicketProvider>();
    final offerProvider = context.watch<OfferProvider>();

    final isPageLoading = ticketProvider.isLoading || offerProvider.isLoading;

    if (user == null) {
      return const Center(child: CircularProgressIndicator());
    }

    /// ✅ SINGLE GLOBAL LOADER
    if (isPageLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final recentTickets = ticketProvider.recentTickets;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 10),

                /// Header
                ShaderMask(
                  shaderCallback: (bounds) => const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [AppColors.success, AppColors.primary],
                  ).createShader(bounds),
                  child: Text(
                    'Hello,',
                    style: TextStyle(
                      fontSize: ScreenUtils.sp(30),
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),

                Text(
                  user.name,
                  style: const TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.w700,
                    height: 1,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),

                const Text(
                  'Welcome to the Customer Service Portal',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 20),
                Center(child: StackCarousel()),
                const SizedBox(height: 20),

                /// Segmented Tabs
                Center(
                  child: AppSegmentedTabs(
                    tabs: const ['Create Ticket', 'Products', 'Assets'],
                    selectedIndex: selectedTab,
                    onChanged: (index) async {
                      if (index != 0) {
                        setState(() => selectedTab = index);
                      }

                      switch (index) {
                        case 0:
                          final result = await Navigator.push<bool>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CreateTicketUi(),
                            ),
                          );
                          if (result == true) {
                            final appState = context.read<AppState>();
                            await context.read<TicketProvider>().loadTickets(
                              clientId: appState.currentUser!.id,
                            );
                          }
                          break;

                        case 1:
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NoProduct(),
                            ),
                          );
                          break;

                        case 2:
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const AssetProfileUi(),
                            ),
                          );
                          break;
                      }
                    },
                  ),
                ),

                const SizedBox(height: 12),

                /// 🎫 Tickets
                recentTickets.isEmpty
                    ? NoDetails(
                        onCreate: () async {
                          final result = await Navigator.push<bool>(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const CreateTicketUi(),
                            ),
                          );
                          if (result == true) {
                            final appState = context.read<AppState>();
                            await context.read<TicketProvider>().loadTickets(
                              clientId: appState.currentUser!.id,
                            );
                          }
                        },
                      )
                    : Column(
                        spacing: 10,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Recent Tickets',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: recentTickets.length,
                            itemBuilder: (context, index) {
                              final item = recentTickets[index];
                              return AppTicketCard(
                                priority: item.priority,
                                ticketId: item.customId,
                                title: item.name,
                                type: item.ticketType,
                                status: item.status,
                                contactName: item.assignedTo.isNotEmpty
                                    ? item.assignedTo.first.fullName
                                    : '-',
                                mobileNumber:
                                    item.assignedTo.isNotEmpty &&
                                        item
                                            .assignedTo
                                            .first
                                            .mobileNumber
                                            .isNotEmpty
                                    ? item.assignedTo.first.mobileNumber.first
                                    : '',
                                onTap: () {
                                  showTicketDetailsDialog(
                                    context: context,
                                    title: item.name,
                                    description: item.description,
                                    ticketNo: item.customId,
                                    status: item.status,
                                    type: item.ticketType,
                                    contact: item.assignedTo.isNotEmpty
                                        ? item.assignedTo.first.fullName
                                        : '-',
                                    createdDate: formatDate(item.createdAt),
                                    updatedDate: formatDate(item.updatedAt),
                                  );
                                },
                              );
                            },
                          ),
                        ],
                      ),

                /// 🎁 Offers
                if (offerProvider.offers.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),
                      Row(
                        spacing: 15,
                        children: [
                          const Text(
                            'Grab Our Latest',
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'Exclusive Deals',
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  fontFamily: 'DancingScript',
                                  fontWeight: FontWeight.w700,
                                  fontSize: 24,
                                  color: AppColors.pink,
                                ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: offerProvider.offers.length,
                        itemBuilder: (context, index) {
                          final offer = offerProvider.offers[index];
                          return OfferCard(
                            title: offer.name,
                            subtitle: offer.forName,
                            accentColor: offerColor(offer.forName),
                            validTill: offer.offerEndOn,
                            discountPercent: offer.value,
                          );
                        },
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
