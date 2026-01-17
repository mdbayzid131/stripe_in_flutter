import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:get/get.dart';

class PaymentController extends GetxController {
  final Dio _dio = Dio();
  Future<void> initPaymentSheet({
    required String amount,
    required String currency,
    required String merchantName,
  }) async {
    try {
      final paymentIntent = await _createPaymentIntent(amount, currency);
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: paymentIntent['client_secret'],
          merchantDisplayName: merchantName,
          style: ThemeMode.light,
        ),
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<void> presentPaymentSheet() async {
    await Stripe.instance.presentPaymentSheet();
  }

  Future<Map<String, dynamic>> _createPaymentIntent(
    String amount,
    String currency,
  ) async {
    final body = {
      'amount': (int.parse(amount) * 100)
          .toString(), // Stripe accepts amount in cents
      'currency': currency,
      'payment_method_types[]': 'card',
    };
    final response = await _dio.post(
      'https://api.stripe.com/v1/payment_intents',
      data: body,
      options: Options(
        headers: {
          'Authorization':
              'Bearer sk_test_51Sqdq4Rd5fx95tKZdnmgyDFCtRJtvs7G0IDdMMc2pGwSSso1muFONhm2NguBfLlTz0N2lRpk5eGBP5RmcSInFxBM00wibifpVq',
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      ),
    );
    return response.data;
  }
}
