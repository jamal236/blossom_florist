import 'package:flutter/material.dart';
import '../services/order_service.dart';
import '../services/cart_service.dart';
import '../services/notification_service.dart';
import '../utils/constants.dart';
import 'order_screen.dart';
import '../services/address_service.dart';
import 'address_screen.dart';
import '../services/payment_service.dart';
import 'payment_screen.dart';

class CheckoutScreen extends StatelessWidget {
  const CheckoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
  final cart = CartService.instance;
  final address = AddressService.instance;

    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      appBar: AppBar(
        title: const Text(
          "Checkout",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

///================ ALAMAT =================

const Text(
  "Alamat Pengiriman",
  style: TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 18,
  ),
),

const SizedBox(height: 12),

Container(
  padding: const EdgeInsets.all(18),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(.05),
        blurRadius: 10,
        offset: const Offset(0, 4),
      ),
    ],
  ),
  child: address.hasAddress
      ? Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(
                  Icons.location_on,
                  color: AppColors.primary,
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [

                      Text(
                        address.receiverName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(address.phone),

                      const SizedBox(height: 5),

                      Text(address.address),

                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AddressScreen(),
                    ),
                  );

                  (context as Element).markNeedsBuild();
                },
                icon: const Icon(Icons.edit_location),
                label: const Text("Ubah Alamat"),
              ),
            ),
          ],
        )
      : Column(
          children: [

            const Icon(
              Icons.location_off,
              size: 45,
              color: Colors.grey,
            ),

            const SizedBox(height: 12),

            const Text(
              "Belum ada alamat pengiriman",
              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const AddressScreen(),
                    ),
                  );

                  (context as Element).markNeedsBuild();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      AppColors.primary,
                ),
                child: const Text(
                  "Tambah Alamat",
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
),
            const SizedBox(height: 25),

            ///================ PRODUK =================

            const Text(
              "Produk",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 15),

            ...cart.items.map((item) {
              return Container(
                margin: const EdgeInsets.only(bottom: 15),
                padding: const EdgeInsets.all(15),

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.05),
                      blurRadius: 8,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),

                child: Row(
                  children: [

                    Container(
                      width: 75,
                      height: 75,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8),
                        child: Image.asset(
                          item.flower.image,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          Text(
                            item.flower.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            item.flower.category,
                            style: const TextStyle(
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 6),

                          Text(
                            "${item.quantity} x Rp ${item.flower.price.toInt()}",
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                        ],
                      ),
                    ),

                  ],
                ),
              );
            }),

            const SizedBox(height: 20),

            ///================ METODE PEMBAYARAN =================

            const Text(
              "Metode Pembayaran",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 12),

            InkWell(
  borderRadius: BorderRadius.circular(20),
  onTap: () async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const PaymentScreen(),
      ),
    );

    (context as Element).markNeedsBuild();
  },
  child: Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Row(
      children: [
        const Icon(
          Icons.account_balance_wallet,
          color: AppColors.primary,
        ),

        const SizedBox(width: 12),

        Expanded(
          child: Text(
            PaymentService.getMethod(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
      ],
    ),
  ),
),

            const SizedBox(height: 25),

            ///================ RINCIAN PEMBAYARAN =================

            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      const Text("Subtotal"),

                      Text(
                        "Rp ${cart.total.toInt()}",
                      ),

                    ],
                  ),

                  const SizedBox(height: 12),

                  const Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      Text("Ongkir"),

                      Text("Rp 20.000"),

                    ],
                  ),

                  const Divider(height: 30),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      const Text(
                        "Total",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      Text(
                        "Rp ${(cart.total + 20000).toInt()}",
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),

                    ],
                  ),

                ],
              ),
            ),

            const SizedBox(height: 30),

                        SizedBox(
  width: double.infinity,
  height: 55,
  child: ElevatedButton(
onPressed: () {

  // Keranjang kosong
  if (cart.items.isEmpty) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Keranjang masih kosong."),
      ),
    );
    return;
  }

  // Alamat belum diisi
  if (!address.hasAddress) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Silakan isi alamat pengiriman terlebih dahulu.",
        ),
      ),
    );
    return;
  }

  /// Simpan ke Riwayat Pesanan
  OrderService.instance.addOrder(
    Order(
      items: cart.items
          .map(
            (e) => OrderItem(
              flower: e.flower,
              quantity: e.quantity,
            ),
          )
          .toList(),
      total: cart.total + 20000,
      date: DateTime.now(),
    ),
  );

  /// Tambah Notifikasi
  NotificationService.instance.addNotification(
    title: "Pesanan Berhasil",
    message:
        "Pesanan bunga berhasil dibuat dan sedang diproses.",
    icon: Icons.shopping_bag,
  );

  /// Kosongkan Keranjang
  cart.clear();

  /// Pindah ke halaman sukses
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => const OrderScreen(),
    ),
  );
},
    style: ElevatedButton.styleFrom(
      backgroundColor: AppColors.primary,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
    child: const Text(
      "Buat Pesanan",
      style: TextStyle(
        color: Colors.white,
        fontSize: 18,
      ),
    ),
  ),
),

const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }
}