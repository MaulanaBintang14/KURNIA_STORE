import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  // ========== BOTTOM NAV STATE ==========
  int bottomIndex = 0;

  // ========== SLIDER BANNER ==========
  final List<String> promoBanner = [
    "assets/images/banner1.jpg",
    "assets/images/banner2.jpg",
    "assets/images/banner3.jpg",
  ];

  // ========== LIST KATEGORI (GLOBAL) ==========
  final List<Map<String, dynamic>> category = [
    {"icon": Icons.man, "name": "Pria"},
    {"icon": Icons.woman, "name": "Wanita"},
    {"icon": Icons.child_care, "name": "Anak"},
    {"icon": Icons.watch, "name": "Jam Tangan"},
    {"icon": Icons.shopping_bag, "name": "Tas"},
    {"icon": Icons.wallet, "name": "Dompet"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      // ===================== APPBAR =====================
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Image.asset(
              "assets/images/logo.png",
              height: 36,
            ),
            const SizedBox(width: 12),
            const Text(
              "Kurnia Store",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color(0xFF005BBB),
              ),
            ),
          ],
        ),
        actions: [
          const Icon(Icons.notifications_none, size: 26, color: Colors.black87),
          const SizedBox(width: 12),

          // 🔥 PERBAIKAN: tombol cart sekarang bisa navigate
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, size: 26, color: Colors.black87),
            onPressed: () => Get.toNamed('/cart'),
          ),

          const SizedBox(width: 16),
        ],
      ),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===================== SEARCH BAR =====================
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 5),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Cari produk...",
                  prefixIcon: const Icon(Icons.search),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 4),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // ===================== BANNER SLIDER =====================
            SizedBox(
              height: 160,
              child: PageView.builder(
                itemCount: promoBanner.length,
                controller: PageController(viewportFraction: 0.92),
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.only(right: 12),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: Image.asset(
                        promoBanner[index],
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            // ===================== TITLE KATEGORI =====================
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Kategori",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),

            // ===================== LIST KATEGORI =====================
            _buildCategories(),

            const SizedBox(height: 20),

            // ===================== PRODUK TERBARU =====================
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                "Produk Terbaru",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),

            const SizedBox(height: 12),

            _buildProductGrid(),
          ],
        ),
      ),

      // ===================== BOTTOM NAV =====================
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: bottomIndex,
        onTap: (i) {
          setState(() => bottomIndex = i);

          // 🔥 TAMBAHAN NAVIGASI BOTTOM NAV
          if (i == 1) {
            Get.toNamed('/product-catalog');
          }
          if (i == 3) {
            Get.toNamed('/account'); // kalau belum ada, aman saja
          }
        },
        selectedItemColor: const Color(0xFF005BBB),
        unselectedItemColor: Colors.grey.shade600,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.apps), label: "Kategori"),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: "Notifikasi"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Akun"),
        ],
      ),
    );
  }

  // ===========================================================
  // KATEGORI — FIXED NO DUPLIKASI
  // ===========================================================
  Widget _buildCategories() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      height: 110,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: category.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, i) {
          return GestureDetector(
            onTap: () {
              // 🔥 Navigate ke Catalog + kirim kategori
              Get.toNamed('/product-catalog', arguments: {
                "kategori": category[i]["name"],
              });
            },
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Icon(
                    category[i]["icon"],
                    size: 32,
                    color: const Color(0xFF005BBB),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  category[i]["name"],
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // ===========================================================
  // PRODUCT GRID
  // ===========================================================
  Widget _buildProductGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.68,
      ),
      itemBuilder: (context, i) {
        return GestureDetector(
          onTap: () {
            Get.toNamed('/product-detail');
          },
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
                  child: Image.asset(
                    "assets/images/product${(i % 3) + 1}.jpg",
                    height: 160,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Produk Fashion Premium",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        "Rp 149.000",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF005BBB),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 16, color: Colors.amber),
                          SizedBox(width: 4),
                          Text("4.8 (120)")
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
    );
  }
}
