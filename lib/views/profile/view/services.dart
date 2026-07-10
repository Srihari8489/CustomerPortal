import 'package:customerportal/app/dashboard.dart';
import 'package:customerportal/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

const Map<String, Map<String, List<String>>> services = {
  'Web Services': {
    'Web Development': [
      'Static Website',
      'Dynamic Website',
      'Ecommerce Website',
    ],
    'Web Applications': [
      'Custom WebApplication',
      'CRM Web Application',
      'API Web Application',
    ],
    'Design': ['UI/UX Design', 'Graphic Design', 'Poster Design'],
    'Ecommerce Demo': ['Ecommerce Demo', 'Infyshopy', 'Portfolio'],
    'ISP Services': [
      'Internet Leased Line',
      'SME Internet',
      'Business Broadband',
    ],
    'Other Services': [
      'Static Website',
      'Dynamic Website',
      'Ecommerce Website',
    ],
  },
  'IT Support': {
    'Networking': [
      'Router | Switch',
      'SD-WAN | Hub',
      'End Point Security',
      'Fiber Solution',
    ],
    'Desktop Solutions': [
      'Branded Desktop',
      'Assembled Desktop',
      'Work Station',
      'Gaming Desktop',
    ],
    'Laptop Solutions': [
      'Gaming Desktop',
      'Consumer Laptops',
      'Work Station',
      'Commercial Laptops',
    ],
    'Security Solutions': [
      'Firewall',
      'CCTV solutions',
      'Bio-Metric',
      'Boom Barrier',
    ],
    'Printer Solutions': [
      'Laser I color',
      'Thermal I Dot Matnx',
      'Multi Function',
      'Scanner',
    ],
    'Accessories': ['Ram I HDD', 'Motherboard', 'Keyboard', 'Moniter'],
    'AV Solutions': ['Smart Projector', 'Interactive Panel', 'Smart TV'],
    'Billing Machines': [
      'POS Machine',
      'Barcode Scanner',
      'Kiosk',
      'Billing Apps',
    ],
  },
};

class ServicesSection extends StatefulWidget {
  const ServicesSection({super.key});

  @override
  State<ServicesSection> createState() => _ServicesSectionState();
}

class _ServicesSectionState extends State<ServicesSection> {
  bool isWebOpen = true;
  bool isItOpen = true;
  String? expandedCategory;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),

          /// WEB SERVICES
          _sectionTitle('Web Services'),

          const SizedBox(height: 16),
          if (isWebOpen) _serviceCard('Web Services'),

          const SizedBox(height: 16),

          /// IT SUPPORT
          _sectionTitle('IT Support'),

          const SizedBox(height: 16),
          if (isItOpen) _serviceCard('IT Support'),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.icon,
      ),
    );
  }

  /// 🔹 SINGLE CARD – INLINE EXPAND
  Widget _serviceCard(String section) {
    final categories = services[section]!;

    return _cardContainer(
      child: Column(
        children: categories.entries.map((entry) {
          final category = entry.key;
          final items = entry.value;
          final isExpanded = expandedCategory == category;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              InkWell(
                onTap: () {
                  setState(() {
                    expandedCategory = isExpanded ? null : category;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          category,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      Image.asset(
                        isExpanded
                            ? 'assets/icons/minus.png'
                            : 'assets/icons/add.png',
                        width: 22,
                        height: 22,
                      ),
                    ],
                  ),
                ),
              ),

              /// INLINE ITEMS
              if (isExpanded && items.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 12, bottom: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: items.map((item) {
                      return InkWell(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const DashboardUi(initialIndex: 2),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// 🔹 BULLET
                              const Text(
                                '•',
                                style: TextStyle(fontSize: 18, height: 1.2),
                              ),
                              const SizedBox(width: 8),

                              /// 🔹 TEXT
                              Expanded(
                                child: Text(
                                  item,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),

              if (category != categories.keys.last)
                Divider(color: Colors.grey.withOpacity(0.2), height: 1),
            ],
          );
        }).toList(),
      ),
    );
  }

  Widget _cardContainer({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.icon.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 5,
            offset: const Offset(0, 0),
          ),
        ],
      ),
      child: child,
    );
  }
}
