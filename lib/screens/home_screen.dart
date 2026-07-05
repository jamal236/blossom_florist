import 'package:flutter/material.dart';

import '../data/flower_data.dart';
import '../models/flower.dart';
import '../utils/constants.dart';
import '../widgets/bottom_navbar.dart';
import '../widgets/flower_card.dart';
import '../widgets/promo_banner.dart';
import 'cart_screen.dart';
import 'detail_screen.dart';
import 'notification_screen.dart';
import 'profile_screen.dart';
import 'wishlist_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final TextEditingController searchController =
      TextEditingController();

  List<Flower> filteredFlowers = [];

  @override
  void initState() {
    super.initState();
    filteredFlowers = List.from(flowers);
  }

  void searchFlower(String keyword) {
    setState(() {
      if (keyword.trim().isEmpty) {
        filteredFlowers = List.from(flowers);
      } else {
        filteredFlowers = flowers.where((flower) {
          return flower.name
                  .toLowerCase()
                  .contains(keyword.toLowerCase()) ||
              flower.category
                  .toLowerCase()
                  .contains(keyword.toLowerCase());
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f7f7),

      bottomNavigationBar: BottomNavbar(
        currentIndex: currentIndex,
        onTap: (index) {
          if (index == 0) return;

          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const WishlistScreen(),
              ),
            );
          }

          if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const CartScreen(),
              ),
            );
          }

          if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    const ProfileScreen(),
              ),
            );
          }
        },
      ),

      body: Column(
        children: [

          ///================ HEADER ===================

          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(
              top: 55,
              left: 20,
              right: 20,
              bottom: 25,
            ),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(35),
                bottomRight: Radius.circular(35),
              ),
            ),

            child: Column(
              children: [

                Row(
                  children: [

                    const Icon(
                      Icons.location_on,
                      color: Colors.white,
                    ),

                    const SizedBox(width: 8),

                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          Text(
                            "Lokasi",
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),

                          SizedBox(height: 3),

                          Text(
                            "Aceh, Indonesia",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 17,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius:
                            BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        onPressed: () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const CartScreen(),
                            ),
                          );

                          setState(() {});
                        },
                        icon: const Icon(
                          Icons.shopping_cart_outlined,
                          color: Colors.white,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius:
                            BorderRadius.circular(12),
                      ),
                      child: Stack(
                        children: [
                          IconButton(
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const NotificationScreen(),
                                ),
                              );

                              setState(() {});
                            },
                            icon: const Icon(
                              Icons.notifications_none,
                              color: Colors.white,
                            ),
                          ),

                          Positioned(
                            right: 8,
                            top: 8,
                            child: Container(
                              width: 10,
                              height: 10,
                              decoration:
                                  const BoxDecoration(
                                color: Colors.red,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                TextField(
                  controller: searchController,
                  onChanged: searchFlower,

                  decoration: InputDecoration(
                    hintText:
                        "Cari bunga atau kategori...",

                    prefixIcon:
                        const Icon(Icons.search),

                    suffixIcon: searchController
                            .text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              searchController.clear();
                              searchFlower("");
                            },
                            icon:
                                const Icon(Icons.close),
                          )
                        : const Icon(Icons.tune),

                    filled: true,
                    fillColor: Colors.white,

                    contentPadding:
                        const EdgeInsets.symmetric(
                      vertical: 0,
                    ),

                    border: OutlineInputBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ],
            ),
          ),

          ///================ BODY ===================

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  const PromoBanner(),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [

                      const Text(
                        "Rekomendasi Untukmu",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      Text(
                        "${filteredFlowers.length} Produk",
                        style: const TextStyle(
                          color: AppColors.primary,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                                    LayoutBuilder(
                    builder: (context, constraints) {

                      int crossAxisCount;

                      if (constraints.maxWidth >= 1400) {
                        crossAxisCount = 5;
                      } else if (constraints.maxWidth >= 1000) {
                        crossAxisCount = 4;
                      } else if (constraints.maxWidth >= 700) {
                        crossAxisCount = 3;
                      } else {
                        crossAxisCount = 2;
                      }

                      if (filteredFlowers.isEmpty) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: 60,
                          ),
                          child: Center(
                            child: Column(
                              children: const [

                                Icon(
                                  Icons.search_off,
                                  size: 80,
                                  color: Colors.grey,
                                ),

                                SizedBox(height: 20),

                                Text(
                                  "Produk tidak ditemukan",
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                SizedBox(height: 8),

                                Text(
                                  "Coba gunakan kata kunci lain",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 16,
                                  ),
                                ),

                              ],
                            ),
                          ),
                        );
                      }

                      return GridView.builder(
                        shrinkWrap: true,
                        physics:
                            const NeverScrollableScrollPhysics(),
                        itemCount: filteredFlowers.length,

                        gridDelegate:
                            SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: crossAxisCount,
                          crossAxisSpacing: 18,
                          mainAxisSpacing: 18,
                          mainAxisExtent: 330,
                        ),

                        itemBuilder: (context, index) {

                          final flower =
                              filteredFlowers[index];

                          return FlowerCard(
                            flower: flower,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      DetailScreen(
                                    flower: flower,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),

                  const SizedBox(height: 30),

                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}