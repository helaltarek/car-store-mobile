import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:intl/intl.dart';
import '../features/auth/presentation/provider/auth_provider.dart';
import '../features/booking/presentation/provider/booking_provider.dart';
import '../models/service.dart';
import '../utils/constants.dart';
import '../widgets/custom_button.dart';

class BookServiceScreen extends StatefulWidget {
  final Service service;

  const BookServiceScreen({super.key, required this.service});

  @override
  State<BookServiceScreen> createState() => _BookServiceScreenState();
}

class _BookServiceScreenState extends State<BookServiceScreen> {
  DateTime _selectedDate = DateTime.now().add(const Duration(days: 1));
  TimeOfDay _selectedTime = const TimeOfDay(hour: 9, minute: 0);
  String _selectedVehicleType = 'Sedan';
  bool _isBooking = false;

  final List<String> _vehicleTypes = [
    'Sedan',
    'SUV',
    'Truck',
    'Motorcycle',
    'Van',
    'Hatchback',
    'Convertible',
    'Wagon'
  ];

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Book Service',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service Summary
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing20),
              decoration: BoxDecoration(
                color: AppColors.backgroundLight,
                borderRadius: BorderRadius.circular(AppDimensions.radius12),
                boxShadow: [AppShadows.small],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(AppDimensions.radius8),
                          image: DecorationImage(
                            image: widget.service.imageUrl.isNotEmpty
                                ? NetworkImage(widget.service.imageUrl)
                                : const AssetImage(
                                        'assets/images/logo_no_background.png')
                                    as ImageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: AppDimensions.spacing12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.service.name,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                            ),
                            const SizedBox(height: AppDimensions.spacing4),
                            Text(
                              widget.service.traderName,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.textSecondary,
                                  ),
                            ),
                            const SizedBox(height: AppDimensions.spacing8),
                            Row(
                              children: [
                                RatingBar.builder(
                                  initialRating: widget.service.rating,
                                  minRating: 1,
                                  direction: Axis.horizontal,
                                  allowHalfRating: true,
                                  itemCount: 5,
                                  itemSize: 16,
                                  ignoreGestures: true,
                                  itemBuilder: (context, _) => const Icon(
                                    Icons.star,
                                    color: AppColors.accentYellow,
                                  ),
                                  onRatingUpdate: (rating) {},
                                ),
                                const SizedBox(width: AppDimensions.spacing8),
                                Text(
                                  '${widget.service.rating} (${widget.service.reviewCount} reviews)',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                        color: AppColors.textSecondary,
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppDimensions.spacing16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Service Fee',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontWeight: FontWeight.w500,
                            ),
                      ),
                      Text(
                        '\$${widget.service.price.toStringAsFixed(2)}',
                        style:
                            Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primaryDark,
                                ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacing24),

            // Date Selection
            Text(
              'Select Date & Time',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing12),

            Row(
              children: [
                Expanded(
                  child: _buildDateTimeSelector(
                    label: 'Date',
                    value: DateFormat('MMM dd, yyyy').format(_selectedDate),
                    icon: Icons.calendar_today,
                    onTap: _selectDate,
                  ),
                ),
                const SizedBox(width: AppDimensions.spacing12),
                Expanded(
                  child: _buildDateTimeSelector(
                    label: 'Time',
                    value: _selectedTime.format(context),
                    icon: Icons.access_time,
                    onTap: _selectTime,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppDimensions.spacing24),

            // Vehicle Type
            Text(
              'Vehicle Type',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing12),

            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: AppDimensions.spacing16),
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.secondarySilver, width: 1),
                borderRadius: BorderRadius.circular(AppDimensions.radius8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedVehicleType,
                  isExpanded: true,
                  items: _vehicleTypes.map((type) {
                    return DropdownMenuItem(
                      value: type,
                      child: Text(type),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedVehicleType = value!;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: AppDimensions.spacing24),

            // Additional Notes
            Text(
              'Additional Notes (Optional)',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing12),

            TextField(
              maxLines: 3,
              decoration: InputDecoration(
                hintText:
                    'Any special instructions or notes for the service provider...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                  borderSide: BorderSide(
                    color: AppColors.secondarySilver,
                    width: 1,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppDimensions.radius8),
                  borderSide: BorderSide(
                    color: AppColors.primaryDark,
                    width: 2,
                  ),
                ),
              ),
              onChanged: (value) {},
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Booking Summary
            Container(
              padding: const EdgeInsets.all(AppDimensions.spacing20),
              decoration: BoxDecoration(
                color: AppColors.secondarySilver.withOpacity(0.05),
                borderRadius: BorderRadius.circular(AppDimensions.radius12),
              ),
              child: Column(
                children: [
                  _buildSummaryRow('Service', widget.service.name),
                  const SizedBox(height: AppDimensions.spacing8),
                  _buildSummaryRow(
                      'Date', DateFormat('MMM dd, yyyy').format(_selectedDate)),
                  const SizedBox(height: AppDimensions.spacing8),
                  _buildSummaryRow('Time', _selectedTime.format(context)),
                  const SizedBox(height: AppDimensions.spacing8),
                  _buildSummaryRow('Vehicle', _selectedVehicleType),
                  const SizedBox(height: AppDimensions.spacing12),
                  Divider(color: AppColors.secondarySilver.withOpacity(0.3)),
                  const SizedBox(height: AppDimensions.spacing8),
                  _buildSummaryRow(
                    'Total',
                    '\$${widget.service.price.toStringAsFixed(2)}',
                    isTotal: true,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Book Service Button
            CustomButton(
              text: _isBooking ? 'Booking...' : 'Confirm Booking',
              onPressed: _isBooking ? null : _bookService,
              type: ButtonType.primary,
              size: ButtonSize.large,
            ),

            const SizedBox(height: AppDimensions.spacing16),

            // Terms
            Center(
              child: Text(
                'By booking this service, you agree to our Terms of Service.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                textAlign: TextAlign.center,
              ),
            ),

            const SizedBox(height: AppDimensions.spacing20),
          ],
        ),
      ),
    );
  }

  Widget _buildDateTimeSelector({
    required String label,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.secondarySilver, width: 1),
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryDark, size: 20),
            const SizedBox(width: AppDimensions.spacing12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textSecondary,
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  const SizedBox(height: AppDimensions.spacing4),
                  Text(
                    value,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_drop_down,
              color: AppColors.primaryDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color:
                    isTotal ? AppColors.primaryDark : AppColors.textSecondary,
                fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              ),
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: isTotal ? AppColors.primaryDark : AppColors.textPrimary,
                fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500,
              ),
        ),
      ],
    );
  }

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  Future<void> _selectTime() async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null && picked != _selectedTime) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  Future<void> _bookService() async {
    setState(() {
      _isBooking = true;
    });

    try {
      final bookingProvider = Provider.of<BookingProvider>(context, listen: false);

      // Create the scheduled date and time datetime
      final scheduledDateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        _selectedTime.hour,
        _selectedTime.minute,
      );

      final success = await bookingProvider.createBooking(
        serviceId: int.parse(widget.service.id),
        scheduledAt: scheduledDateTime,
        contactNumber: '05512345678', // Example, you can add a form field
        location: 'Riyadh, Saudi Arabia', // Example, you can add a form field
        // notes: 'Any notes', // Add a notes field in the UI
        // additionalServices: [], // Add additional services selection
      );

      if (mounted) {
        if (success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Service booked successfully!'),
              backgroundColor: AppColors.success,
            ),
          );
          Navigator.of(context).pop(); // Go back to service details
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(bookingProvider.error ?? 'Failed to book service'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to book service: $e'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isBooking = false;
        });
      }
    }
  }
}
