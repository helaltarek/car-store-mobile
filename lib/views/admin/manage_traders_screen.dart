import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';

class TraderData {
  final String id;
  final String businessName;
  final String email;
  final String phoneNumber;
  final List<String> categories;
  final bool isVerified;
  final bool isActive;
  final int totalProducts;
  final double totalSales;
  final DateTime joinDate;

  TraderData({
    required this.id,
    required this.businessName,
    required this.email,
    required this.phoneNumber,
    required this.categories,
    required this.isVerified,
    required this.isActive,
    required this.totalProducts,
    required this.totalSales,
    required this.joinDate,
  });

  String get status =>
      isActive ? (isVerified ? 'Active' : 'Pending') : 'Suspended';
  String get businessType =>
      categories.isNotEmpty ? categories.first : 'General';
}

class ManageTradersScreen extends StatefulWidget {
  const ManageTradersScreen({super.key});

  @override
  State<ManageTradersScreen> createState() => _ManageTradersScreenState();
}

class _ManageTradersScreenState extends State<ManageTradersScreen> {
  String _searchQuery = '';
  String _statusFilter = 'All';

  final List<TraderData> _mockTraders = [
    TraderData(
      id: '1',
      businessName: 'AutoParts Pro',
      email: 'contact@autopartspro.com',
      phoneNumber: '+1 234 567 8900',
      categories: ['Parts Retailer'],
      isVerified: true,
      isActive: true,
      totalProducts: 150,
      totalSales: 45230.50,
      joinDate: DateTime.now().subtract(const Duration(days: 30)),
    ),
    TraderData(
      id: '2',
      businessName: 'CarCare Services',
      email: 'info@carcare.com',
      phoneNumber: '+1 234 567 8901',
      categories: ['Service Provider'],
      isVerified: false,
      isActive: true,
      totalProducts: 0,
      totalSales: 0.0,
      joinDate: DateTime.now().subtract(const Duration(days: 7)),
    ),
    TraderData(
      id: '3',
      businessName: 'TireWorld',
      email: 'sales@tireworld.com',
      phoneNumber: '+1 234 567 8902',
      categories: ['Tires & Wheels'],
      isVerified: true,
      isActive: true,
      totalProducts: 89,
      totalSales: 18750.25,
      joinDate: DateTime.now().subtract(const Duration(days: 60)),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final filteredTraders = _mockTraders.where((trader) {
      final matchesSearch = trader.businessName
              .toLowerCase()
              .contains(_searchQuery.toLowerCase()) ||
          trader.email.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesStatus =
          _statusFilter == 'All' || trader.status == _statusFilter;
      return matchesSearch && matchesStatus;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Manage Traders',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Search and Filter Bar
          Container(
            padding: const EdgeInsets.all(AppDimensions.spacing20),
            color: AppColors.backgroundLight,
            child: Column(
              children: [
                TextField(
                  onChanged: (value) => setState(() => _searchQuery = value),
                  decoration: InputDecoration(
                    hintText: 'Search traders...',
                    prefixIcon:
                        Icon(Icons.search, color: AppColors.primaryDark),
                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                      borderSide: BorderSide(
                        color: AppColors.secondarySilver,
                        width: 1,
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius8),
                      borderSide: BorderSide(
                        color: AppColors.primaryDark,
                        width: 2,
                      ),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: AppDimensions.spacing16),
                Row(
                  children: [
                    Text(
                      'Filter by Status:',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    const SizedBox(width: AppDimensions.spacing12),
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        value: _statusFilter,
                        items: ['All', 'Active', 'Pending', 'Suspended']
                            .map((status) => DropdownMenuItem(
                                  value: status,
                                  child: Text(status),
                                ))
                            .toList(),
                        onChanged: (value) =>
                            setState(() => _statusFilter = value!),
                        decoration: InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius:
                                BorderRadius.circular(AppDimensions.radius8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: AppDimensions.spacing12,
                            vertical: AppDimensions.spacing8,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Traders List
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(AppDimensions.spacing20),
              itemCount: filteredTraders.length,
              itemBuilder: (context, index) {
                final trader = filteredTraders[index];
                return _buildTraderCard(trader);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTraderCard(TraderData trader) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimensions.spacing16),
      padding: const EdgeInsets.all(AppDimensions.spacing20),
      decoration: BoxDecoration(
        color: AppColors.backgroundLight,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        boxShadow: [AppShadows.small],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          trader.businessName,
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                        const SizedBox(width: AppDimensions.spacing8),
                        if (trader.isVerified)
                          Icon(
                            Icons.verified,
                            color: AppColors.accentYellow,
                            size: 20,
                          ),
                      ],
                    ),
                    const SizedBox(height: AppDimensions.spacing4),
                    Text(
                      trader.businessType,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacing12,
                  vertical: AppDimensions.spacing4,
                ),
                decoration: BoxDecoration(
                  color: _getStatusColor(trader.status).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius20),
                ),
                child: Text(
                  trader.status,
                  style: TextStyle(
                    color: _getStatusColor(trader.status),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing16),

          // Contact Info
          Row(
            children: [
              Icon(Icons.email, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: AppDimensions.spacing8),
              Expanded(
                child: Text(
                  trader.email,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppDimensions.spacing8),
          Row(
            children: [
              Icon(Icons.phone, size: 16, color: AppColors.textSecondary),
              const SizedBox(width: AppDimensions.spacing8),
              Text(
                trader.phoneNumber,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing16),

          // Stats
          Row(
            children: [
              Expanded(
                child: _buildStatItem(
                  'Products',
                  trader.totalProducts.toString(),
                  Icons.inventory,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  'Sales',
                  '\$${trader.totalSales.toStringAsFixed(0)}',
                  Icons.attach_money,
                ),
              ),
              Expanded(
                child: _buildStatItem(
                  'Joined',
                  '${trader.joinDate.day}/${trader.joinDate.month}',
                  Icons.calendar_today,
                ),
              ),
            ],
          ),

          const SizedBox(height: AppDimensions.spacing20),

          // Actions
          Row(
            children: [
              Expanded(
                child: CustomButton(
                  text: trader.status == 'Pending' ? 'Approve' : 'View Details',
                  onPressed: () => _handleTraderAction(trader, 'approve'),
                  type: trader.status == 'Pending'
                      ? ButtonType.primary
                      : ButtonType.secondary,
                  size: ButtonSize.small,
                ),
              ),
              const SizedBox(width: AppDimensions.spacing12),
              Expanded(
                child: CustomButton(
                  text: trader.status == 'Active' ? 'Suspend' : 'Reject',
                  onPressed: () => _handleTraderAction(trader, 'reject'),
                  type: ButtonType.secondary,
                  size: ButtonSize.small,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, String value, IconData icon) {
    return Column(
      children: [
        Icon(icon, size: 20, color: AppColors.primaryDark),
        const SizedBox(height: AppDimensions.spacing4),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppColors.textSecondary,
              ),
        ),
      ],
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return Colors.green;
      case 'Pending':
        return AppColors.accentYellow;
      case 'Suspended':
        return AppColors.accentRed;
      default:
        return AppColors.textSecondary;
    }
  }

  void _handleTraderAction(TraderData trader, String action) {
    String message;
    if (action == 'approve') {
      if (trader.status == 'Pending') {
        message = 'Trader ${trader.businessName} has been approved!';
      } else {
        message = 'Viewing details for ${trader.businessName}';
      }
    } else {
      if (trader.status == 'Active') {
        message = 'Trader ${trader.businessName} has been suspended!';
      } else {
        message = 'Trader ${trader.businessName} has been rejected!';
      }
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}
