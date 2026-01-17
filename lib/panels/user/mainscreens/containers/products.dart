import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobile_vault/panels/user/productDetailsScreens/lib/panels/user/productDetailsScreens/product_detail_page.dart';
import 'package:mobile_vault/services/database_product.dart';

class ProductsPage extends StatefulWidget {
  final String category;
  final String searchQuery;

  ProductsPage({required this.category, required this.searchQuery});

  @override
  _ProductsPageState createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  String selectedCategory = "All";
  String selectedBrand = "All";
  String selectedSortOption = "None";

  final List<String> categories = [
    "All",
    'SmartPhones',
    'Chargers',
    'Headsets',
    'Cases and Covers',
    'Screen protectors',
    'Power Bank',
  ];

  final List<String> brands = [
    "All",
    'Apple',
    'Samsung',
    'Xiaomi',
    'Oppo',
    'Vivo',
    'Realme',
    'Huawei',
  ];

  final List<String> sortOptions = [
    "None",
    "A-Z",
    "Z-A",
    "Low to High",
    "High to Low",
    "Popularity",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Products",
          style: TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.blueAccent,
      ),
      body: Column(
        children: [
          _buildFilterRow(brands, selectedBrand, (value) {
            setState(() => selectedBrand = value);
          }),
          _buildFilterRow(categories, selectedCategory, (value) {
            setState(() => selectedCategory = value);
          }),

          DropdownButton<String>(
            value: selectedSortOption,
            items: sortOptions
                .map(
                  (option) => DropdownMenuItem(
                value: option,
                child: Text("Sort: $option"),
              ),
            )
                .toList(),
            onChanged: (value) {
              setState(() => selectedSortOption = value!);
            },
          ),

          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: DatabaseProduct().viewProducts(
                category: selectedCategory,
                brand: selectedBrand,
              ),
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                      child: CircularProgressIndicator());
                }

                if (!snapshot.hasData ||
                    snapshot.data!.docs.isEmpty) {
                  return const Center(
                      child: Text("No products found"));
                }

                List<DocumentSnapshot> products =
                    snapshot.data!.docs;

                // 🔹 SORTING LOGIC
                if (selectedSortOption == "A-Z") {
                  products.sort((a, b) =>
                      a['title'].toString().compareTo(b['title']));
                } else if (selectedSortOption == "Z-A") {
                  products.sort((a, b) =>
                      b['title'].toString().compareTo(a['title']));
                } else if (selectedSortOption == "Low to High") {
                  products.sort((a, b) =>
                      double.parse(a['price'])
                          .compareTo(double.parse(b['price'])));
                } else if (selectedSortOption == "High to Low") {
                  products.sort((a, b) =>
                      double.parse(b['price'])
                          .compareTo(double.parse(a['price'])));
                } else if (selectedSortOption == "Popularity") {
                  products.sort((a, b) {
                    final dataA = a.data() as Map<String, dynamic>;
                    final dataB = b.data() as Map<String, dynamic>;

                    final popularityA =
                        (dataA['views'] ?? 0) +
                            (dataA['orders'] ?? 0);
                    final popularityB =
                        (dataB['views'] ?? 0) +
                            (dataB['orders'] ?? 0);

                    return popularityB.compareTo(popularityA);
                  });
                }

                return GridView.builder(
                  padding: const EdgeInsets.all(10),
                  itemCount: products.length,
                  gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    final product =
                    products[index].data() as Map<String, dynamic>;

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ProductDetailPage(
                                  product: {
                                    ...product,
                                    'id': products[index].id,
                                  },
                                  userId: '',
                                ),
                          ),
                        );
                      },
                      child: Card(
                        child: Column(
                          children: [
                            Image.network(
                              product['imageUrl'] ?? '',
                              height: 140,
                              fit: BoxFit.cover,
                            ),
                            Text(product['title'] ?? ''),
                            Text("Rs. ${product['price']}"),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterRow(
      List<String> items,
      String selected,
      Function(String) onSelect,
      ) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: items.map((item) {
          final isSelected = selected == item;
          return Padding(
            padding: const EdgeInsets.all(4),
            child: ElevatedButton(
              onPressed: () => onSelect(item),
              style: ElevatedButton.styleFrom(
                backgroundColor:
                isSelected ? Colors.blue : Colors.white,
                foregroundColor:
                isSelected ? Colors.white : Colors.black,
              ),
              child: Text(item),
            ),
          );
        }).toList(),
      ),
    );
  }
}
