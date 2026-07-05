import 'package:flutter/material.dart';

import '../services/user_service.dart';
import '../services/payment_service.dart';
import '../utils/constants.dart';
import 'notification_screen.dart';
import 'login_screen.dart';
import 'payment_screen.dart';
import 'order_history_screen.dart';
import 'address_screen.dart';
import 'wishlist_screen.dart';
import 'cart_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserService.instance;

    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Profile",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),

            /// FOTO PROFIL
            const CircleAvatar(
              radius: 55,
              backgroundColor: AppColors.primary,
              child: Icon(
                Icons.person,
                size: 60,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 15),

            Text(
              user.name.isEmpty ? "Guest" : user.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              user.email.isEmpty ? "guest@gmail.com" : user.email,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: 180,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.edit),
                label: const Text("Edit Profile"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            /// ===================== AKUN =====================

            _buildSectionTitle("Akun"),

            _buildMenu(
              Icons.shopping_bag_outlined,
              "Riwayat Pesanan",
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const OrderHistoryScreen(),
                  ),
                );
              },
            ),

            _buildMenu(
              Icons.favorite_border,
              "Wishlist",
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const WishlistScreen(),
                  ),
                );
              },
            ),

            _buildMenu(
              Icons.shopping_cart_outlined,
              "Keranjang",
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const CartScreen(),
                  ),
                );
              },
            ),

            const SizedBox(height: 20),

            /// ===================== PENGATURAN =====================

            _buildSectionTitle("Pengaturan"),

            _buildMenu(
              Icons.location_on_outlined,
              "Alamat Pengiriman",
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AddressScreen(),
                  ),
                );
              },
            ),

            _buildMenu(
              Icons.payment,
              "Metode Pembayaran",
              () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PaymentScreen(),
                  ),
                );
              },
              subtitle: PaymentService.getMethod(),
            ),

_buildMenu(
  Icons.notifications_none,
  "Notifikasi",
  () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const NotificationScreen(),
      ),
    );
  },
),

            const SizedBox(height: 20),

            /// ===================== LAINNYA =====================

            _buildSectionTitle("Lainnya"),

            _buildMenu(
              Icons.help_outline,
              "Pusat Bantuan",
              () {},
            ),

            _buildMenu(
              Icons.info_outline,
              "Tentang Aplikasi",
              () {
                showAboutDialog(
                  context: context,
                  applicationName: "Blossom Florist",
                  applicationVersion: "1.0.0",
                  applicationLegalese: "© 2026 Blossom Florist",
                );
              },
            ),

            const SizedBox(height: 30),

            /// ===================== LOGOUT =====================

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {
                    user.logout();

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.logout),
                  label: const Text("Logout"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  static Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  static Widget _buildMenu(
    IconData icon,
    String title,
    VoidCallback onTap, {
    String? subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withOpacity(.1),
          child: Icon(
            icon,
            color: AppColors.primary,
          ),
        ),
        title: Text(title),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 17,
        ),
        onTap: onTap,
      ),
    );
  }
}