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

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'COO Dashboard - OIDD_Rec1',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: loadDashboardData,
            tooltip: 'Làm mới dữ liệu',
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Tổng quan hôm nay',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              currentDate,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
            ),
            const SizedBox(height: 24),

            // KPI Cards Row 1
            Row(
              children: [
                Expanded(
                  child: KPICard(
                    title: 'Doanh thu hôm nay',
                    value: formatCurrency(kpis['daily_revenue'] ?? 0),
                    icon: Icons.attach_money,
                    color: Colors.green,
                    trend: '+12.5%',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: KPICard(
                    title: 'Đơn hàng',
                    value: '${kpis['daily_orders'] ?? 0}',
                    icon: Icons.shopping_cart,
                    color: Colors.blue,
                    trend: '+8.3%',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: KPICard(
                    title: 'Khách hàng',
                    value: '${kpis['daily_customers'] ?? 0}',
                    icon: Icons.people,
                    color: Colors.orange,
                    trend: '+5.7%',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: KPICard(
                    title: 'Giá trị TB/Đơn',
                    value: formatCurrency(kpis['average_order_value'] ?? 0),
                    icon: Icons.trending_up,
                    color: Colors.purple,
                    trend: '+3.2%',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // KPI Cards Row 2
            Row(
              children: [
                Expanded(
                  child: KPICard(
                    title: 'Vòng quay kho',
                    value: '${kpis['inventory_turnover'] ?? 0}',
                    icon: Icons.inventory,
                    color: Colors.teal,
                    trend: '+0.5',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: KPICard(
                    title: 'Tỷ lệ đơn hoàn hảo',
                    value: '${kpis['perfect_order_rate'] ?? 0}%',
                    icon: Icons.check_circle,
                    color: Colors.green,
                    trend: '+1.2%',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: KPICard(
                    title: 'Tỷ lệ giữ chân KH',
                    value: '${kpis['customer_retention_rate'] ?? 0}%',
                    icon: Icons.favorite,
                    color: Colors.pink,
                    trend: '+2.1%',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: KPICard(
                    title: 'Biên lợi nhuận',
                    value: '${kpis['gross_margin_percent'] ?? 0}%',
                    icon: Icons.account_balance_wallet,
                    color: Colors.indigo,
                    trend: '+0.8%',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 32),

            // Revenue Chart
            Text(
              'Xu hướng doanh thu 7 ngày',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: SizedBox(
                  height: 300,
                  child: RevenueChart(
                    data: List<Map<String, dynamic>>.from(
                      dashboardData['revenue_trend'] ?? [],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),

            // Top Products & Branch Performance
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Products
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Top 5 sản phẩm bán chạy',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 16),
                          ...List.generate(
                            (dashboardData['top_products'] as List?)?.length ??
                                0,
                            (index) {
                              final product =
                                  dashboardData['top_products'][index];
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      backgroundColor: Colors.blue[100],
                                      child: Text(
                                        '${index + 1}',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            product['name'],
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Text(
                                            'SL: ${product['quantity']}',
                                            style: TextStyle(
                                              fontSize: 12,
                                              color: Colors.grey[600],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Text(
                                      formatCurrency(product['revenue']),
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green,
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
                  ),
                ),
                const SizedBox(width: 16),

                // Branch Performance
                Expanded(
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hiệu suất chi nhánh',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                          const SizedBox(height: 16),
                          ...List.generate(
                            (dashboardData['branch_performance'] as List?)
                                    ?.length ??
                                0,
                            (index) {
                              final branch =
                                  dashboardData['branch_performance'][index];
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          branch['branch'],
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        Text(
                                          formatCurrency(branch['revenue']),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    LinearProgressIndicator(
                                      value: branch['revenue'] / 15000000,
                                      backgroundColor: Colors.grey[200],
                                      valueColor:
                                          const AlwaysStoppedAnimation<Color>(
                                        Colors.blue,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '${branch['orders']} đơn hàng',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey[600],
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
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
