import 'package:flutter/material.dart';
import '../../utils/constants.dart';
import '../../widgets/custom_button.dart';

class PaymentScreen extends StatefulWidget {
  final Map<String, dynamic> shippingAddress;

  const PaymentScreen({super.key, required this.shippingAddress});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _cardNumberController = TextEditingController();
  final _expiryDateController = TextEditingController();
  final _cvvController = TextEditingController();
  final _cardholderNameController = TextEditingController();

  String _selectedPaymentMethod = 'credit_card';
  bool _saveCard = false;

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryDateController.dispose();
    _cvvController.dispose();
    _cardholderNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Payment Method',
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
            // Payment Method Selection
            Text(
              'Select Payment Method',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),

            // Payment Options
            _buildPaymentMethodOption(
              'credit_card',
              'Credit/Debit Card',
              Icons.credit_card,
              isSelected: _selectedPaymentMethod == 'credit_card',
            ),
            const SizedBox(height: AppDimensions.spacing8),
            _buildPaymentMethodOption(
              'paypal',
              'PayPal',
              Icons.account_balance_wallet,
              isSelected: _selectedPaymentMethod == 'paypal',
            ),
            const SizedBox(height: AppDimensions.spacing8),
            _buildPaymentMethodOption(
              'apple_pay',
              'Apple Pay',
              Icons.apple,
              isSelected: _selectedPaymentMethod == 'apple_pay',
            ),

            const SizedBox(height: AppDimensions.spacing24),

            // Card Details Form
            if (_selectedPaymentMethod == 'credit_card') ...[
              Text(
                'Card Details',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              const SizedBox(height: AppDimensions.spacing16),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    // Card Number
                    TextFormField(
                      controller: _cardNumberController,
                      decoration: InputDecoration(
                        labelText: 'Card Number',
                        hintText: '1234 5678 9012 3456',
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
                        prefixIcon: const Icon(Icons.credit_card),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your card number';
                        }
                        // Basic validation for card number length
                        final cleanValue = value.replaceAll(' ', '');
                        if (cleanValue.length < 13 || cleanValue.length > 19) {
                          return 'Please enter a valid card number';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: AppDimensions.spacing16),

                    // Expiry Date and CVV
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            controller: _expiryDateController,
                            decoration: InputDecoration(
                              labelText: 'Expiry Date',
                              hintText: 'MM/YY',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius8),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius8),
                                borderSide: BorderSide(
                                  color: AppColors.secondarySilver,
                                  width: 1,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius8),
                                borderSide: BorderSide(
                                  color: AppColors.primaryDark,
                                  width: 2,
                                ),
                              ),
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter expiry date';
                              }
                              // Basic MM/YY validation
                              final regex = RegExp(r'^(0[1-9]|1[0-2])\/\d{2}$');
                              if (!regex.hasMatch(value)) {
                                return 'Please enter valid MM/YY';
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: AppDimensions.spacing12),
                        Expanded(
                          child: TextFormField(
                            controller: _cvvController,
                            decoration: InputDecoration(
                              labelText: 'CVV',
                              hintText: '123',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius8),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius8),
                                borderSide: BorderSide(
                                  color: AppColors.secondarySilver,
                                  width: 1,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(
                                    AppDimensions.radius8),
                                borderSide: BorderSide(
                                  color: AppColors.primaryDark,
                                  width: 2,
                                ),
                              ),
                            ),
                            keyboardType: TextInputType.number,
                            obscureText: true,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return 'Please enter CVV';
                              }
                              if (value.length < 3 || value.length > 4) {
                                return 'Please enter valid CVV';
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppDimensions.spacing16),

                    // Cardholder Name
                    TextFormField(
                      controller: _cardholderNameController,
                      decoration: InputDecoration(
                        labelText: 'Cardholder Name',
                        hintText: 'John Doe',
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
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter cardholder name';
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: AppDimensions.spacing16),

                    // Save Card Option
                    Row(
                      children: [
                        Checkbox(
                          value: _saveCard,
                          onChanged: (value) {
                            setState(() {
                              _saveCard = value ?? false;
                            });
                          },
                          activeColor: AppColors.primaryDark,
                        ),
                        const SizedBox(width: AppDimensions.spacing8),
                        Text(
                          'Save card for future purchases',
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ] else if (_selectedPaymentMethod == 'paypal') ...[
              // PayPal Placeholder
              Container(
                padding: const EdgeInsets.all(AppDimensions.spacing24),
                decoration: BoxDecoration(
                  color: AppColors.secondarySilver.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  border: Border.all(
                    color: AppColors.secondarySilver.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.account_balance_wallet,
                      size: 48,
                      color: AppColors.primaryDark,
                    ),
                    const SizedBox(height: AppDimensions.spacing12),
                    Text(
                      'PayPal',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: AppDimensions.spacing8),
                    Text(
                      'You will be redirected to PayPal to complete your payment.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ] else if (_selectedPaymentMethod == 'apple_pay') ...[
              // Apple Pay Placeholder
              Container(
                padding: const EdgeInsets.all(AppDimensions.spacing24),
                decoration: BoxDecoration(
                  color: AppColors.secondarySilver.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(AppDimensions.radius12),
                  border: Border.all(
                    color: AppColors.secondarySilver.withOpacity(0.3),
                  ),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.apple,
                      size: 48,
                      color: AppColors.primaryDark,
                    ),
                    const SizedBox(height: AppDimensions.spacing12),
                    Text(
                      'Apple Pay',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                    const SizedBox(height: AppDimensions.spacing8),
                    Text(
                      'Touch ID or Face ID required to complete payment.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: AppDimensions.spacing32),

            // Continue Button
            CustomButton(
              text: 'Review Order',
              onPressed: () {
                if (_selectedPaymentMethod == 'credit_card') {
                  if (_formKey.currentState!.validate()) {
                    final paymentInfo = {
                      'method': _selectedPaymentMethod,
                      'cardNumber': _cardNumberController.text,
                      'expiryDate': _expiryDateController.text,
                      'cvv': _cvvController.text,
                      'cardholderName': _cardholderNameController.text,
                      'saveCard': _saveCard,
                    };

                    Navigator.of(context).pushNamed(
                      '/checkout/confirmation',
                      arguments: {
                        'shippingAddress': widget.shippingAddress,
                        'paymentInfo': paymentInfo,
                      },
                    );
                  }
                } else {
                  final paymentInfo = {
                    'method': _selectedPaymentMethod,
                  };

                  Navigator.of(context).pushNamed(
                    '/checkout/confirmation',
                    arguments: {
                      'shippingAddress': widget.shippingAddress,
                      'paymentInfo': paymentInfo,
                    },
                  );
                }
              },
              type: ButtonType.primary,
              size: ButtonSize.large,
            ),

            const SizedBox(height: AppDimensions.spacing16),

            // Back Button
            Center(
              child: TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Text(
                  'Back to Address',
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: AppColors.primaryDark,
                        fontWeight: FontWeight.w500,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodOption(String value, String label, IconData icon,
      {bool isSelected = false}) {
    return InkWell(
      onTap: () {
        setState(() {
          _selectedPaymentMethod = value;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(AppDimensions.spacing16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryDark.withOpacity(0.05)
              : AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(AppDimensions.radius12),
          border: Border.all(
            color: isSelected
                ? AppColors.primaryDark
                : AppColors.secondarySilver.withOpacity(0.3),
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color:
                  isSelected ? AppColors.primaryDark : AppColors.textSecondary,
              size: 24,
            ),
            const SizedBox(width: AppDimensions.spacing12),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      color: isSelected
                          ? AppColors.primaryDark
                          : AppColors.textPrimary,
                    ),
              ),
            ),
            if (isSelected)
              Icon(
                Icons.check_circle,
                color: AppColors.primaryDark,
                size: 20,
              ),
          ],
        ),
      ),
    );
  }
}
