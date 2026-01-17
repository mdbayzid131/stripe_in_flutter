import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'screens/payment_screen.dart';

import 'package:flutter_stripe/flutter_stripe.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();
  Stripe.publishableKey = "pk_test_51Sqdq4Rd5fx95tKZ6OJ3wouCQ7Sylhj0wVyboj0yA6fzZbH6qSnnNfpOSfy9aHDqp80QExOppENIqdVm1ZU4tk7500k40mmMJe";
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