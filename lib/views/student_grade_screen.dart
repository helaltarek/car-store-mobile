import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../widgets/responsive_layout.dart';

class StudentGradeScreen extends StatefulWidget {
  const StudentGradeScreen({super.key});

  @override
  State<StudentGradeScreen> createState() => _StudentGradeScreenState();
}

class _StudentGradeScreenState extends State<StudentGradeScreen> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      title: 'Course Results',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Results for: Quality Management',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing24),
            // Overall Grade Card
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing24),
              decoration: BoxDecoration(
                color: AppColors.primaryCharcoal,
                borderRadius: BorderRadius.circular(AppDimensions.radius12),
              ),
              child: Column(
                children: [
                  Text(
                    'Overall Grade',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.textLight,
                        ),
                  ),
                  const SizedBox(height: AppDimensions.spacing16),
                  Text(
                    'A',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppColors.accentYellow,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  Text(
                    'Excellent Performance',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textLight,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spacing24),
            // Progress Indicators
            Text(
              'Grade Breakdown',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildProgressItem('Midterm Exam', 85, '85%'),
            const SizedBox(height: AppDimensions.spacing12),
            _buildProgressItem('Coursework', 90, '90%'),
            const SizedBox(height: AppDimensions.spacing12),
            _buildProgressItem('Final Exam', 88, '88%'),
            const SizedBox(height: AppDimensions.spacing24),
            // Survey Notice
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing16),
              decoration: BoxDecoration(
                color: AppColors.warning.withOpacity(0.1),
                borderRadius: BorderRadius.circular(AppDimensions.radius12),
                border: Border.all(color: AppColors.warning),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Important Notice',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.warning,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  const SizedBox(height: AppDimensions.spacing8),
                  Text(
                    'You must complete the course survey to view your final grade.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textPrimary,
                        ),
                  ),
                  const SizedBox(height: AppDimensions.spacing16),
                  ElevatedButton(
                    onPressed: () {
                      // Navigate to survey
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.accentYellow,
                      foregroundColor: AppColors.primaryDark,
                    ),
                    child: const Text('Take Survey'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppDimensions.spacing24),
            // Course Details
            Text(
              'Course Information',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildDetailItem('Course Code', 'QM101'),
            _buildDetailItem('Instructor', 'Dr. Ahmed Mohamed'),
            _buildDetailItem('Credits', '3'),
            _buildDetailItem('Semester', 'Fall 2024'),
          ],
        ),
      ),
    );
  }

  Widget _buildProgressItem(String title, double percentage, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                  ),
            ),
            Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.accentYellow,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
        const SizedBox(height: AppDimensions.spacing8),
        LinearProgressIndicator(
          value: percentage / 100,
          backgroundColor: AppColors.secondarySilver,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.accentYellow),
        ),
      ],
    );
  }

  Widget _buildDetailItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimensions.spacing8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
          Text(
            value,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                ),
          ),
        ],
      ),
    );
  }
}
