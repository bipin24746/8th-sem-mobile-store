import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobile_vault/core/utils/fuzzy_search.dart';
import 'package:mobile_vault/panels/user/productDetailsScreens/lib/panels/user/productDetailsScreens/product_detail_page.dart';
import 'package:mobile_vault/services/database_product.dart';

class ProductSearchPage extends StatelessWidget {
  final String searchQuery;
  final String category;
  final String brand;

  const ProductSearchPage({
    Key? key,
    required this.searchQuery,
    required this.category,
    required this.brand,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Search Results for '$searchQuery'",
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: DatabaseProduct().viewProducts(
          category: category,
          brand: brand,
        ),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text("No products found", style: TextStyle(fontSize: 18)),
            );
          }

          // 🔹 STEP 1: FUZZY SEARCH FILTER
          final products = snapshot.data!.docs.where((doc) {
            final data = doc.data() as Map<String, dynamic>;

            final title = data['title'] ?? '';
            final brand = data['brand'] ?? '';
            final category = data['category'] ?? '';
            final tags = List<String>.from(data['tags'] ?? []);

            return fuzzyMatch(title, searchQuery) ||
                fuzzyMatch(brand, searchQuery) ||
                fuzzyMatch(category, searchQuery) ||
                tags.any((tag) => fuzzyMatch(tag, searchQuery));
          }).toList();

          if (products.isEmpty) {
            return const Center(
              child: Text("No products match your search"),
            );
          }

          // 🔹 STEP 2: BEST MATCH FIRST (LEVENSHTEIN)
          products.sort((a, b) {
            final titleA =
                (a.data() as Map<String, dynamic>)['title'] ?? '';
            final titleB =
                (b.data() as Map<String, dynamic>)['title'] ?? '';

            final scoreA = levenshteinDistance(
              normalize(titleA),
              normalize(searchQuery),
            );
            final scoreB = levenshteinDistance(
              normalize(titleB),
              normalize(searchQuery),
            );

            return scoreA.compareTo(scoreB);
          });

          // 🔹 STEP 3: POPULARITY SORT (VIEWS + ORDERS)
          products.sort((a, b) {
            final dataA = a.data() as Map<String, dynamic>;
            final dataB = b.data() as Map<String, dynamic>;

            final popularityA =
                (dataA['views'] ?? 0) + (dataA['orders'] ?? 0);
            final popularityB =
                (dataB['views'] ?? 0) + (dataB['orders'] ?? 0);

            return popularityB.compareTo(popularityA);
          });

          return GridView.builder(
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (context, index) {
              final product =
              products[index].data() as Map<String, dynamic>;

              final imageUrl = product['imageUrl'];
              final title = product['title'] ?? 'No Title';
              final price = product['price']?.toString() ?? '0';

              return GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        product: {
                          ...product,
                          'id': products[index].id,
                        },
                        userId: '',
                      ),
                    ),
                  );
                },
                child: Container(
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.5),
                        spreadRadius: 3,
                        blurRadius: 7,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      if (imageUrl != null)
                        ClipRRect(
                          borderRadius: BorderRadius.circular(20),
                          child: Image.network(
                            imageUrl,
                            height: 110,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        )
                      else
                        Container(height: 70, color: Colors.grey),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "Rs. $price",
                              style: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
