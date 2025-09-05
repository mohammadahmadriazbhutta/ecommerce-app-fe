import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController searchController = TextEditingController();

  // Dummy product list
  final List<Map<String, String>> allProducts = [
    {
      "name": "Nike Air Max",
      "price": "\$120",
      "image": "https://via.placeholder.com/150",
    },
    {
      "name": "Adidas Sneakers",
      "price": "\$110",
      "image": "https://via.placeholder.com/150",
    },
    {
      "name": "Smart Watch",
      "price": "\$80",
      "image": "https://via.placeholder.com/150",
    },
    {
      "name": "Leather Bag",
      "price": "\$90",
      "image": "https://via.placeholder.com/150",
    },
    {
      "name": "Casual Shirt",
      "price": "\$35",
      "image": "https://via.placeholder.com/150",
    },
    {
      "name": "Formal Shoes",
      "price": "\$70",
      "image": "https://via.placeholder.com/150",
    },
  ];

  List<Map<String, String>> searchResults = [];

  void _searchProducts(String query) {
    setState(() {
      searchResults = allProducts
          .where(
            (product) =>
                product["name"]!.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text("Search"),
        centerTitle: true,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Search Bar
            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search products...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () {
                          searchController.clear();
                          _searchProducts("");
                        },
                      )
                    : null,
              ),
              onChanged: (value) => _searchProducts(value),
            ),

            const SizedBox(height: 20),

            // Search Results
            Expanded(
              child: searchResults.isEmpty && searchController.text.isNotEmpty
                  ? const Center(child: Text("No products found 😔"))
                  : GridView.builder(
                      itemCount: searchResults.isEmpty
                          ? allProducts.length
                          : searchResults.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisExtent: 220,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                      itemBuilder: (context, index) {
                        final product = searchResults.isEmpty
                            ? allProducts[index]
                            : searchResults[index];
                        return GestureDetector(
                          onTap: () {
                            // TODO: Navigate to Product Detail Page
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black12,
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AspectRatio(
                                  aspectRatio: 1,
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.network(
                                      product["image"]!,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  product["name"]!,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  product["price"]!,
                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
