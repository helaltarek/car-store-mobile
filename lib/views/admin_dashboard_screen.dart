import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../utils/constants.dart';
import '../widgets/responsive_layout.dart';

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() => _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      body: Row(
        children: [
          // Sidebar
          Container(
            width: 250,
            color: AppColors.primaryCharcoal,
            child: Column(
              children: [
                const SizedBox(height: AppDimensions.spacing24),
                Text(
                  'Admin Panel',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        color: AppColors.textLight,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: AppDimensions.spacing32),
                _buildSidebarItem(Icons.dashboard, 'Statistics', true),
                _buildSidebarItem(Icons.people, 'Manage Students', false),
                _buildSidebarItem(Icons.book, 'Courses', false),
                _buildSidebarItem(Icons.assessment, 'Reports', false),
              ],
            ),
          ),
          // Main Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimensions.spacing24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Dashboard Overview',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: AppDimensions.spacing24),
                  // Stat Cards
                  Row(
                    children: [
                      _buildStatCard('Total Students', '1,250', Icons.people),
                      const SizedBox(width: AppDimensions.spacing16),
                      _buildStatCard('Courses', '45', Icons.book),
                      const SizedBox(width: AppDimensions.spacing16),
                      _buildStatCard(
                          'Survey Completion', '78%', Icons.check_circle),
                      const SizedBox(width: AppDimensions.spacing16),
                      _buildStatCard('Average Grade', '85%', Icons.grade),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacing32),
                  // Charts
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 300,
                          padding:
                              const EdgeInsets.all(AppDimensions.spacing16),
                          decoration: BoxDecoration(
                            color: AppColors.primaryCharcoal,
                            borderRadius:
                                BorderRadius.circular(AppDimensions.radius12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Survey Completion Rate',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: AppColors.textLight,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              const SizedBox(height: AppDimensions.spacing16),
                              Expanded(
                                child: PieChart(
                                  PieChartData(
                                    sections: [
                                      PieChartSectionData(
                                        value: 78,
                                        title: '78%',
                                        color: AppColors.accentYellow,
                                        radius: 50,
                                      ),
                                      PieChartSectionData(
                                        value: 22,
                                        title: '22%',
                                        color: AppColors.accentRed,
                                        radius: 50,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.spacing16),
                      Expanded(
                        child: Container(
                          height: 300,
                          padding:
                              const EdgeInsets.all(AppDimensions.spacing16),
                          decoration: BoxDecoration(
                            color: AppColors.primaryCharcoal,
                            borderRadius:
                                BorderRadius.circular(AppDimensions.radius12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Grade Distribution',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(
                                      color: AppColors.textLight,
                                      fontWeight: FontWeight.w600,
                                    ),
                              ),
                              const SizedBox(height: AppDimensions.spacing16),
                              Expanded(
                                child: BarChart(
                                  BarChartData(
                                    barGroups: [
                                      BarChartGroupData(x: 0, barRods: [
                                        BarChartRodData(
                                            toY: 20,
                                            color: AppColors.accentYellow)
                                      ]),
                                      BarChartGroupData(x: 1, barRods: [
                                        BarChartRodData(
                                            toY: 35,
                                            color: AppColors.accentYellow)
                                      ]),
                                      BarChartGroupData(x: 2, barRods: [
                                        BarChartRodData(
                                            toY: 25,
                                            color: AppColors.accentYellow)
                                      ]),
                                      BarChartGroupData(x: 3, barRods: [
                                        BarChartRodData(
                                            toY: 15,
                                            color: AppColors.accentYellow)
                                      ]),
                                      BarChartGroupData(x: 4, barRods: [
                                        BarChartRodData(
                                            toY: 5, color: AppColors.accentRed)
                                      ]),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacing32),
                  // Data Table
                  Container(
                    padding: const EdgeInsets.all(AppDimensions.spacing16),
                    decoration: BoxDecoration(
                      color: AppColors.primaryCharcoal,
                      borderRadius:
                          BorderRadius.circular(AppDimensions.radius12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Recent Submissions',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: AppColors.textLight,
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const SizedBox(height: AppDimensions.spacing16),
                        DataTable(
                          columns: const [
                            DataColumn(
                                label: Text('Student ID',
                                    style:
                                        TextStyle(color: AppColors.textLight))),
                            DataColumn(
                                label: Text('Course',
                                    style:
                                        TextStyle(color: AppColors.textLight))),
                            DataColumn(
                                label: Text('Grade',
                                    style:
                                        TextStyle(color: AppColors.textLight))),
                            DataColumn(
                                label: Text('Status',
                                    style:
                                        TextStyle(color: AppColors.textLight))),
                          ],
                          rows: [
                            DataRow(cells: [
                              DataCell(Text('2021001',
                                  style:
                                      TextStyle(color: AppColors.textLight))),
                              DataCell(Text('Quality Management',
                                  style:
                                      TextStyle(color: AppColors.textLight))),
                              DataCell(Text('A',
                                  style: TextStyle(
                                      color: AppColors.accentYellow))),
                              DataCell(Text('Completed',
                                  style: TextStyle(color: AppColors.success))),
                            ]),
                            DataRow(cells: [
                              DataCell(Text('2021002',
                                  style:
                                      TextStyle(color: AppColors.textLight))),
                              DataCell(Text('Quality Management',
                                  style:
                                      TextStyle(color: AppColors.textLight))),
                              DataCell(Text('B+',
                                  style: TextStyle(
                                      color: AppColors.accentYellow))),
                              DataCell(Text('Pending Survey',
                                  style: TextStyle(color: AppColors.warning))),
                            ]),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSidebarItem(IconData icon, String title, bool isSelected) {
    return Container(
      margin: const EdgeInsets.symmetric(
          vertical: AppDimensions.spacing8,
          horizontal: AppDimensions.spacing16),
      padding: const EdgeInsets.all(AppDimensions.spacing12),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.accentYellow.withOpacity(0.2)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(AppDimensions.radius8),
      ),
      child: Row(
        children: [
          Icon(icon,
              color: isSelected ? AppColors.accentYellow : AppColors.textLight),
          const SizedBox(width: AppDimensions.spacing12),
          Text(
            title,
            style: TextStyle(
              color: isSelected ? AppColors.accentYellow : AppColors.textLight,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        decoration: BoxDecoration(
          color: AppColors.primaryCharcoal,
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.accentYellow, size: 32),
            const SizedBox(height: AppDimensions.spacing8),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    color: AppColors.accentYellow,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            Text(
              title,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textLight,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
