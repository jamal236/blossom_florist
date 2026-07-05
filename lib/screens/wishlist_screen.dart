import 'package:flutter/material.dart';

import '../services/cart_service.dart';
import '../services/wishlist_service.dart';
import '../utils/constants.dart';

class WishlistScreen extends StatefulWidget {
  const WishlistScreen({super.key});

  @override
  State<WishlistScreen> createState() => _WishlistScreenState();
}

class _WishlistScreenState extends State<WishlistScreen> {
  final wishlist = WishlistService.instance;
  final cart = CartService.instance;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Wishlist (${wishlist.items.length})",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: wishlist.items.isEmpty
          ? _buildEmpty()
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: wishlist.items.length,
              itemBuilder: (context, index) {
                final flower = wishlist.items[index];

                return Card(
                  elevation: 4,
                  shadowColor: Colors.black12,
                  margin: const EdgeInsets.only(bottom: 18),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// Placeholder Gambar
Container(
  width: 90,
  height: 90,
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(15),
    color: Colors.white,
  ),
  clipBehavior: Clip.antiAlias,
  child: Image.asset(
    flower.image,
    fit: BoxFit.cover,
    errorBuilder: (context, error, stackTrace) {
      return const Center(
        child: Icon(
          Icons.local_florist,
          color: AppColors.primary,
          size: 45,
        ),
      );
    },
  ),
),

                        const SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment:
                                CrossAxisAlignment.start,
                            children: [

                              Text(
                                flower.name,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),

                              const SizedBox(height: 5),

                              Text(
                                flower.category,
                                style: const TextStyle(
                                  color: Colors.grey,
                                ),
                              ),

                              const SizedBox(height: 10),

                              Container(
                                padding:
                                    const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.primary
                                      .withOpacity(0.1),
                                  borderRadius:
                                      BorderRadius.circular(20),
                                ),
                                child: Text(
                                  "Rp ${flower.price.toStringAsFixed(0)}",
                                  style: const TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 15),

                              Row(
                                children: [

                                  Expanded(
                                    child:
                                        ElevatedButton.icon(
                                      onPressed: () {

                                        cart.addToCart(flower);

                                        ScaffoldMessenger.of(
                                                context)
                                            .showSnackBar(
                                          SnackBar(
                                            backgroundColor:
                                                AppColors
                                                    .primary,
                                            content: Text(
                                              "${flower.name} berhasil ditambahkan ke keranjang",
                                            ),
                                          ),
                                        );
                                      },
                                      icon: const Icon(
                                        Icons.shopping_cart,
                                        size: 18,
                                        color: Colors.white,
                                      ),
                                      label: const Text(
                                        "Keranjang",
                                        style: TextStyle(
                                          color: Colors.white,
                                        ),
                                      ),
                                      style: ElevatedButton
                                          .styleFrom(
                                        backgroundColor:
                                            AppColors.primary,
                                        shape:
                                            RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius
                                                  .circular(
                                                      12),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(width: 8),

                                  IconButton(
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (_) =>
                                            AlertDialog(
                                          title: const Text(
                                              "Hapus Wishlist"),
                                          content: Text(
                                            "Hapus ${flower.name} dari wishlist?",
                                          ),
                                          actions: [

                                            TextButton(
                                              onPressed: () {
                                                Navigator.pop(
                                                    context);
                                              },
                                              child:
                                                  const Text(
                                                      "Batal"),
                                            ),

                                            ElevatedButton(
                                              style:
                                                  ElevatedButton
                                                      .styleFrom(
                                                backgroundColor:
                                                    Colors.red,
                                              ),
                                              onPressed: () {
                                                setState(() {
                                                  wishlist
                                                      .remove(
                                                          flower);
                                                });

                                                Navigator.pop(
                                                    context);
                                              },
                                              child:
                                                  const Text(
                                                "Hapus",
                                                style:
                                                    TextStyle(
                                                  color: Colors
                                                      .white,
                                                ),
                                              ),
                                            ),

                                          ],
                                        ),
                                      );
                                    },
                                    icon: const Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                    ),
                                  )

                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Container(
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Colors.pink.shade50,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.favorite_border,
                size: 70,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Wishlist Masih Kosong",
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Tambahkan bunga favoritmu agar lebih mudah ditemukan nanti.",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.grey,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.shopping_bag),
              label: const Text("Mulai Belanja"),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(15),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}