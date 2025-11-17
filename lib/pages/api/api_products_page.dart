import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:kurnia_store/pages/api/api_detail_page.dart';


class ApiProductsPage extends StatelessWidget {
  const ApiProductsPage({super.key});

  Future<List<dynamic>> fetchProducts() async {
    final res =
        await http.get(Uri.parse("https://fakestoreapi.com/products"));

    if (res.statusCode == 200) {
      return jsonDecode(res.body);
    } else {
      throw Exception("Gagal mengambil data API");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Produk API"),
      ),
      body: FutureBuilder(
        future: fetchProducts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final data = snapshot.data as List;

          return ListView.separated(
            itemCount: data.length,
            separatorBuilder: (_, __) => const Divider(),
            itemBuilder: (context, index) {
              final item = data[index];

             return ListTile(
              onTap: () {
                Navigator.push(
                context,
      MaterialPageRoute(
        builder: (_) => ApiDetailPage(item: item),
      ),
    );
  },
  leading: Image.network(
    item["image"],
    width: 50,
    height: 50,
    fit: BoxFit.cover,
  ),
                title: Text(item["title"]),
                subtitle: Text("Rp ${item["price"]}"),
              );
            },
          );
        },
      ),
    );
  }
}
