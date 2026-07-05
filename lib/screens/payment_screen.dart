import 'package:flutter/material.dart';
import '../services/payment_service.dart';
import '../utils/constants.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key});

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  String selected = PaymentService.getMethod();

  final List<String> methods = [
    "Transfer Bank",
    "DANA",
    "OVO",
    "GoPay",
    "ShopeePay",
  ];

  void select(String value) {
    setState(() {
      selected = value;
    });

    PaymentService.setMethod(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      appBar: AppBar(
        title: const Text(
          "Metode Pembayaran",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),

      body: ListView.builder(
        padding: const EdgeInsets.all(20),
        itemCount: methods.length,
        itemBuilder: (context, index) {
          final method = methods[index];

          return Card(
            child: ListTile(
              title: Text(method),
              trailing: selected == method
                  ? const Icon(Icons.check_circle, color: Colors.green)
                  : null,
              onTap: () => select(method),
            ),
          );
        },
      ),
    );
  }
}