import 'package:http/http.dart' as http;
import 'dart:convert';

class StripePaymentService {
  final String _publishableKey;
  final String _secretKey;

  StripePaymentService({
    required String publishableKey,
    required String secretKey,
  })  : _publishableKey = publishableKey,
        _secretKey = secretKey;

  // Create payment intent
  Future<Map<String, dynamic>> createPaymentIntent({
    required double amount,
    required String currency,
    String? customerId,
    Map<String, dynamic>? metadata,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_intents'),
        headers: {
          'Authorization': 'Bearer $_secretKey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'amount': (amount * 100).toInt().toString(), // Convert to cents
          'currency': currency,
          if (customerId != null) 'customer': customerId,
          if (metadata != null)
            for (final entry in metadata.entries)
              'metadata[${entry.key}]': entry.value.toString(),
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to create payment intent: ${response.body}');
      }
    } catch (e) {
      throw Exception('Payment intent creation failed: $e');
    }
  }

  // Confirm payment
  Future<Map<String, dynamic>> confirmPayment({
    required String paymentIntentId,
    required String paymentMethodId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse(
            'https://api.stripe.com/v1/payment_intents/$paymentIntentId/confirm'),
        headers: {
          'Authorization': 'Bearer $_secretKey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'payment_method': paymentMethodId,
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to confirm payment: ${response.body}');
      }
    } catch (e) {
      throw Exception('Payment confirmation failed: $e');
    }
  }

  // Create customer
  Future<Map<String, dynamic>> createCustomer({
    required String email,
    String? name,
    String? phone,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.stripe.com/v1/customers'),
        headers: {
          'Authorization': 'Bearer $_secretKey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'email': email,
          if (name != null) 'name': name,
          if (phone != null) 'phone': phone,
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to create customer: ${response.body}');
      }
    } catch (e) {
      throw Exception('Customer creation failed: $e');
    }
  }

  // Create payment method
  Future<Map<String, dynamic>> createPaymentMethod({
    required String type,
    required Map<String, dynamic> cardDetails,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.stripe.com/v1/payment_methods'),
        headers: {
          'Authorization': 'Bearer $_publishableKey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'type': type,
          'card[number]': cardDetails['number'],
          'card[exp_month]': cardDetails['exp_month'],
          'card[exp_year]': cardDetails['exp_year'],
          'card[cvc]': cardDetails['cvc'],
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to create payment method: ${response.body}');
      }
    } catch (e) {
      throw Exception('Payment method creation failed: $e');
    }
  }

  // Retrieve payment intent
  Future<Map<String, dynamic>> retrievePaymentIntent(
      String paymentIntentId) async {
    try {
      final response = await http.get(
        Uri.parse('https://api.stripe.com/v1/payment_intents/$paymentIntentId'),
        headers: {
          'Authorization': 'Bearer $_secretKey',
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to retrieve payment intent: ${response.body}');
      }
    } catch (e) {
      throw Exception('Payment intent retrieval failed: $e');
    }
  }

  // Refund payment
  Future<Map<String, dynamic>> refundPayment({
    required String paymentIntentId,
    double? amount,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('https://api.stripe.com/v1/refunds'),
        headers: {
          'Authorization': 'Bearer $_secretKey',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: {
          'payment_intent': paymentIntentId,
          if (amount != null) 'amount': (amount * 100).toInt().toString(),
        },
      );

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to refund payment: ${response.body}');
      }
    } catch (e) {
      throw Exception('Payment refund failed: $e');
    }
  }

  // Get publishable key (for client-side operations)
  String get publishableKey => _publishableKey;
}
