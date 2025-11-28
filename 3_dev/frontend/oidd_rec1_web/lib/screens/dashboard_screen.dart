import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import '../widgets/kpi_card.dart';
import '../widgets/revenue_chart.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Map<String, dynamic> dashboardData = {};
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadDashboardData();
  }

  Future<void> loadDashboardData() async {
    try {
      final String response =
          await rootBundle.loadString('assets/data/dashboard_data.json');
      final data = json.decode(response);
      setState(() {
        dashboardData = data;
        isLoading = false;
      });
    } catch (e) {
      print('Error loading dashboard data: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  String formatCurrency(num value) {
    try {
      final formatter = NumberFormat.currency(
        locale: 'vi_VN',
        symbol: '₫',
        decimalDigits: 0,
      );
      return formatter.format(value);
    } catch (e) {
      // Fallback if locale not ready
      return '${value.toStringAsFixed(0)} ₫';
    }
  }

  String get currentDate {
    try {
      return DateFormat('EEEE, dd/MM/yyyy', 'vi_VN').format(DateTime.now());
    } catch (e) {
      return DateTime.now().toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }

    final kpis = dashboardData['kpis'] ?? {};
    final screenWidth = MediaQuery.of(context).size.width;
    final isMobile = screenWidth < 600;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC), // Light Grey Background
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: isMobile
            ? IconButton(
                icon: const Icon(Icons.menu, color: Color(0xFF1A202C)),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              )
            : null,
        title: const Text(
          'OIDD_Rec1',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF1A202C),
            letterSpacing: -0.5,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none_rounded, color: Colors.grey),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.refresh_rounded, color: Colors.blue),
            onPressed: loadDashboardData,
            tooltip: 'Làm mới dữ liệu',
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tổng quan hôm nay',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2D3748),
                          ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      currentDate,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.grey[600],
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Responsive KPI Grid
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                _buildResponsiveKPICard(
                  context,
                  title: 'Doanh thu',
                  value: formatCurrency(kpis['daily_revenue'] ?? 0),
                  icon: Icons.attach_money,
                  color: Colors.green,
                  trend: '+12.5%',
                  width: isMobile ? (screenWidth - 40) / 2 - 8 : null,
                ),
                _buildResponsiveKPICard(
                  context,
                  title: 'Đơn hàng',
                  value: '${kpis['daily_orders'] ?? 0}',
                  icon: Icons.shopping_cart,
                  color: Colors.blue,
                  trend: '+8.3%',
                  width: isMobile ? (screenWidth - 40) / 2 - 8 : null,
                ),
                _buildResponsiveKPICard(
                  context,
                  title: 'Khách hàng',
                  value: '${kpis['daily_customers'] ?? 0}',
                  icon: Icons.people,
                  color: Colors.orange,
                  trend: '+5.7%',
                  width: isMobile ? (screenWidth - 40) / 2 - 8 : null,
                ),
                _buildResponsiveKPICard(
                  context,
                  title: 'Giá trị TB',
                  value: formatCurrency(kpis['average_order_value'] ?? 0),
                  icon: Icons.trending_up,
                  color: Colors.purple,
                  trend: '+3.2%',
                  width: isMobile ? (screenWidth - 40) / 2 - 8 : null,
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Revenue Chart Section
            Text(
              'Phân tích doanh thu',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D3748),
                  ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 320,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.05),
                    spreadRadius: 2,
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Xu hướng 7 ngày qua',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.blue[50],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'Tuần này',
                          style: TextStyle(
                            color: Colors.blue,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  Expanded(
                    child: RevenueChart(
                      data: List<Map<String, dynamic>>.from(
                        dashboardData['revenue_trend'] ?? [],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),

            // Bottom Section: Top Products & Branch (Simplified for mobile)
            if (isMobile) ...[
              _buildTopProductsCard(context),
              const SizedBox(height: 16),
              _buildBranchPerformanceCard(context),
            ] else
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildTopProductsCard(context)),
                  const SizedBox(width: 16),
                  Expanded(child: _buildBranchPerformanceCard(context)),
                ],
              ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildResponsiveKPICard(
    BuildContext context, {
    required String title,
    required String value,
    required IconData icon,
    required Color color,
    required String trend,
    double? width,
  }) {
    return SizedBox(
      width: width ?? 260, // Fixed width for desktop, responsive for mobile
      height: 140,
      child: KPICard(
        title: title,
        value: value,
        icon: icon,
        color: color,
        trend: trend,
      ),
    );
  }

  Widget _buildTopProductsCard(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Top sản phẩm',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...List.generate(
              (dashboardData['top_products'] as List?)?.length ?? 0,
              (index) {
                final product = dashboardData['top_products'][index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: index < 3 ? Colors.blue[50] : Colors.grey[50],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          '${index + 1}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: index < 3 ? Colors.blue : Colors.grey,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              product['name'],
                              style: const TextStyle(fontWeight: FontWeight.w600),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              'Đã bán: ${product['quantity']}',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[500],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        formatCurrency(product['revenue']),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF2D3748),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBranchPerformanceCard(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Hiệu suất chi nhánh',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            ...List.generate(
              (dashboardData['branch_performance'] as List?)?.length ?? 0,
              (index) {
                final branch = dashboardData['branch_performance'][index];
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            branch['branch'],
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                            ),
                          ),
                          Text(
                            formatCurrency(branch['revenue']),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: branch['revenue'] / 15000000,
                          backgroundColor: Colors.grey[100],
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.blueAccent.shade400,
                          ),
                          minHeight: 6,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
