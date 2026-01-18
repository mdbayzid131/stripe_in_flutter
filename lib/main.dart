import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'screens/payment_screen.dart';

import 'package:flutter_stripe/flutter_stripe.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = "";
 // Stripe.merchantIdentifier = "merchant.com.yourapp"; // For Apple Pay
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Stripe Payment with GetX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: PaymentScreen(),
    );
  }
}