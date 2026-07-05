import 'package:flutter/material.dart';

import '../models/flower.dart';
import '../services/cart_service.dart';
import '../services/wishlist_service.dart';
import '../utils/constants.dart';
import 'checkout_screen.dart';

class DetailScreen extends StatefulWidget {
  final Flower flower;

  const DetailScreen({
    super.key,
    required this.flower,
  });

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int quantity = 1;
  late bool isFavorite;

  @override
  void initState() {
    super.initState();
    isFavorite = WishlistService.instance.isFavorite(widget.flower);
  }

  @override
  Widget build(BuildContext context) {
    final totalPrice = widget.flower.price * quantity;

    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      bottomNavigationBar: _buildBottomBar(context, totalPrice),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              ///================ APP BAR ================

              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                child: Row(
                  children: [

                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back),
                      ),
                    ),

                    const Spacer(),

                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: IconButton(
onPressed: () {
  setState(() {
    WishlistService.instance.toggleFavorite(widget.flower);
    isFavorite = WishlistService.instance.isFavorite(widget.flower);
  });

  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        isFavorite
            ? "Ditambahkan ke Wishlist"
            : "Dihapus dari Wishlist",
      ),
    ),
  );
},
                        icon: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: Colors.red,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Link produk berhasil dibagikan",
                              ),
                            ),
                          );
                        },
                        icon: const Icon(Icons.share),
                      ),
                    ),

                  ],
                ),
              ),

              ///================ HERO IMAGE ================

              Hero(
                tag: widget.flower.id,
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 20),
                  height: 330,
                  width: double.infinity,

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.05),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(25),
                    child: Image.asset(
  widget.flower.image,
  fit: BoxFit.contain,
  errorBuilder: (context, error, stackTrace) {
    return const Center(
      child: Icon(
        Icons.local_florist,
        color: AppColors.primary,
        size: 120,
      ),
    );
  },
),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(24),

                decoration: const BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(35),
                    topRight: Radius.circular(35),
                  ),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [

                        const Icon(
                          Icons.star,
                          color: Colors.orange,
                          size: 22,
                        ),

                        const SizedBox(width: 5),

                        Text(
                          widget.flower.rating.toString(),
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(width: 8),

                        const Text(
                          "(120 Review)",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),

                      ],
                    ),

                    const SizedBox(height: 18),

                    Text(
                      widget.flower.name,
                      style: const TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      "Rp ${widget.flower.price.toInt()}",
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 30,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(.1),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        widget.flower.category,
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

///================ SELLER =================

Container(
  padding: const EdgeInsets.all(18),
  decoration: BoxDecoration(
    color: Colors.grey.shade100,
    borderRadius: BorderRadius.circular(18),
  ),
  child: Row(
    children: [

      Container(
        width: 60,
        height: 60,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.local_florist,
          color: Colors.white,
          size: 30,
        ),
      ),

      const SizedBox(width: 12),

      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Blossom Florist",
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),

            const SizedBox(height: 5),

            Row(
              children: [

                const Icon(
                  Icons.star,
                  color: Colors.orange,
                  size: 16,
                ),

                const SizedBox(width: 4),

                const Text(
                  "4.9",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(width: 6),

                Expanded(
                  child: Text(
                    "2.000+ Penjualan",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),

              ],
            ),

          ],
        ),
      ),

      const SizedBox(width: 8),

      SizedBox(
        height: 40,
        child: ElevatedButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  "Fitur chat akan segera hadir",
                ),
              ),
            );
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          child: const Text(
            "Chat",
            style: TextStyle(
              color: Colors.white,
            ),
          ),
        ),
      ),

    ],
  ),
),

                    const SizedBox(height: 30),

                    ///================ DESKRIPSI =================

                    const Text(
                      "Deskripsi Produk",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 21,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      widget.flower.description,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                        height: 1.8,
                      ),
                    ),

                    const SizedBox(height: 35),

                    ///================ QUANTITY =================

                    Row(
                      children: [

                        const Text(
                          "Jumlah",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),

                        const Spacer(),

                        InkWell(
                          onTap: () {
                            if (quantity > 1) {
                              setState(() {
                                quantity--;
                              });
                            }
                          },
                          borderRadius:
                              BorderRadius.circular(12),
                          child: Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.remove,
                            ),
                          ),
                        ),

                        Container(
                          width: 55,
                          alignment: Alignment.center,
                          child: Text(
                            quantity.toString(),
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        InkWell(
                          onTap: () {
                            setState(() {
                              quantity++;
                            });
                          },
                          borderRadius:
                              BorderRadius.circular(12),
                          child: Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius:
                                  BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.add,
                              color: Colors.white,
                            ),
                          ),
                        ),

                      ],
                    ),

                    const SizedBox(height: 35),

                    const Divider(),

                    const SizedBox(height: 20),

                                        const Text(
                      "Informasi",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    _buildInfoRow(
                      Icons.local_shipping_outlined,
                      "Pengiriman",
                      "Estimasi 1 - 2 Hari",
                    ),

                    const SizedBox(height: 12),

                    _buildInfoRow(
                      Icons.verified_outlined,
                      "Garansi",
                      "Bunga Segar & Berkualitas",
                    ),

                    const SizedBox(height: 12),

                    _buildInfoRow(
                      Icons.payment,
                      "Pembayaran",
                      "Transfer, COD & E-Wallet",
                    ),

                    const SizedBox(height: 100),

                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  ///================ BOTTOM BAR =================

  Widget _buildBottomBar(
      BuildContext context,
      double totalPrice,
      ) {
    return SafeArea(
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 15, 20, 18),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),
        child: Row(
          children: [

            Container(
              width: 58,
              height: 58,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(.1),
                borderRadius: BorderRadius.circular(18),
              ),
              child: IconButton(
onPressed: () {
  setState(() {
    WishlistService.instance.toggleFavorite(widget.flower);

    isFavorite =
        WishlistService.instance.isFavorite(widget.flower);
  });
},
                icon: Icon(
                  isFavorite
                      ? Icons.favorite
                      : Icons.favorite_border,
                  color: Colors.red,
                ),
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {

                  for (int i = 0; i < quantity; i++) {
                    CartService.instance.addToCart(
                      widget.flower,
                    );
                  }

                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Produk berhasil ditambahkan ke keranjang",
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.shopping_cart),
                label: Text(
                  "Keranjang • Rp ${totalPrice.toInt()}",
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 58),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 12),

            Container(
              height: 58,
              width: 58,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(18),
              ),
              child: IconButton(
                onPressed: () {

                  for (int i = 0; i < quantity; i++) {
                    CartService.instance.addToCart(
                      widget.flower,
                    );
                  }

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const CheckoutScreen(),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.flash_on,
                  color: Colors.white,
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  ///================ INFO ROW =================

  Widget _buildInfoRow(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Row(
      children: [

        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(.08),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            icon,
            color: AppColors.primary,
          ),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                subtitle,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),

            ],
          ),
        ),

      ],
    );
  }
}