import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.4,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Get.back(),
        ),
        title: const Text(
          "Checkout",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 20,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // =============================
            // SECTION: ALAMAT PENGIRIMAN
            // =============================
            _buildSectionTitle("Alamat Pengiriman"),
            _buildAddressCard(),

            const SizedBox(height: 20),

            // =============================
            // SECTION: LIST PRODUK
            // =============================
            _buildSectionTitle("Produk yang Dibeli"),
            _buildProductList(),

            const SizedBox(height: 20),

            // =============================
            // SECTION: METODE PEMBAYARAN
            // =============================
            _buildSectionTitle("Metode Pembayaran"),
            _buildPaymentMethod(),

            const SizedBox(height: 20),

            // =============================
            // SECTION: RINGKASAN PEMBAYARAN
            // =============================
            _buildSectionTitle("Ringkasan Belanja"),
            _buildSummaryBox(),
          ],
        ),
      ),

      // =============================
      // BOTTOM BUTTON BAYAR
      // =============================
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              Get.snackbar(
                "Pembayaran Berhasil",
                "Terima kasih telah berbelanja!",
                backgroundColor: Colors.greenAccent,
                colorText: Colors.black87,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF005BBB),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              "Bayar Sekarang",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ========================================================
  // WIDGET: SECTION TITLE
  // ========================================================
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ========================================================
  // WIDGET: ALAMAT PENGIRIMAN
  // ========================================================
  Widget _buildAddressCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Budi Setiawan",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
          SizedBox(height: 4),
          Text(
            "Jl. Merdeka No. 12, Malang, Jawa Timur",
            style: TextStyle(fontSize: 14, color: Colors.black87),
          ),
          SizedBox(height: 4),
          Text(
            "0877-1234-5678",
            style: TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  // ========================================================
  // WIDGET: LIST PRODUK CHECKOUT
  // ========================================================
  Widget _buildProductList() {
    final List<Map<String, dynamic>> items = [
      {
        "img": "assets/images/product1.jpg",
        "name": "Kemeja Premium Pria",
        "qty": 1,
        "price": 149000,
      },
      {
        "img": "assets/images/product2.jpg",
        "name": "Jaket Wanita Stylish",
        "qty": 1,
        "price": 199000,
      }
    ];

    return Column(
      children: items.map((item) {
        return Container(
          margin: const EdgeInsets.only(bottom: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.06),
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.horizontal(left: Radius.circular(14)),
                child: Image.asset(
                  item["img"],
                  width: 90,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["name"],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Qty: ${item["qty"]}",
                        style: TextStyle(color: Colors.grey.shade700),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Rp ${item["price"]}",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF005BBB),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ========================================================
  // WIDGET: METODE PEMBAYARAN
  // ========================================================
  Widget _buildPaymentMethod() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: const Row(
        children: [
          Icon(Icons.account_balance_wallet, size: 30, color: Color(0xFF005BBB)),
          SizedBox(width: 12),
          Text(
            "Transfer Bank (BCA)",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  // ========================================================
  // WIDGET: RINGKASAN BELANJA
  // ========================================================
  Widget _buildSummaryBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _summaryRow("Subtotal", "Rp 348.000"),
          SizedBox(height: 6),
          _summaryRow("Ongkir", "Rp 20.000"),
          SizedBox(height: 6),
          _summaryRow("Diskon", "- Rp 0"),
          Divider(height: 28, color: Colors.black26),
          _summaryRow(
            "Total Pembayaran",
            "Rp 368.000",
            isTotal: true,
          ),
        ],
      ),
    );
  }
}

// ========================================================
// WIDGET: RINGKASAN ITEM
// ========================================================
class _summaryRow extends StatelessWidget {
  final String left;
  final String right;
  final bool isTotal;

  const _summaryRow(this.left, this.right, {this.isTotal = false, super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          left,
          style: TextStyle(
            fontSize: isTotal ? 18 : 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        Text(
          right,
          style: TextStyle(
            fontSize: isTotal ? 19 : 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
            color: isTotal ? Color(0xFF005BBB) : Colors.black87,
          ),
        ),
      ],
    );
  }
}
