import 'package:flutter/material.dart';

class ProductListingPage extends StatefulWidget {
  final String category;
  final String userRole; // Added to support role-based UI

  const ProductListingPage({
    super.key,
    required this.category,
    required this.userRole,
  });

  @override
  State<ProductListingPage> createState() => _ProductListingPageState();
}

class _ProductListingPageState extends State<ProductListingPage> {
  final List<Map<String, dynamic>> products = [
    {
      "name": "Nike Air Max",
      "price": 120.0,
      "image": "https://via.placeholder.com/150",
      "createdAt": DateTime(2025, 9, 1),
    },
    {
      "name": "Adidas Sneakers",
      "price": 110.0,
      "image": "https://via.placeholder.com/150",
      "createdAt": DateTime(2025, 8, 30),
    },
    {
      "name": "Puma Sports",
      "price": 90.0,
      "image": "https://via.placeholder.com/150",
      "createdAt": DateTime(2025, 9, 2),
    },
    {
      "name": "Formal Shoes",
      "price": 70.0,
      "image": "https://via.placeholder.com/150",
      "createdAt": DateTime(2025, 8, 28),
    },
    {
      "name": "Casual Loafers",
      "price": 65.0,
      "image": "https://via.placeholder.com/150",
      "createdAt": DateTime(2025, 9, 3),
    },
  ];

  String selectedSort = "Newest";

  List<Map<String, dynamic>> getSortedProducts() {
    List<Map<String, dynamic>> sortedProducts = List.from(products);
    switch (selectedSort) {
      case "Low":
        sortedProducts.sort((a, b) => a["price"].compareTo(b["price"]));
        break;
      case "High":
        sortedProducts.sort((a, b) => b["price"].compareTo(a["price"]));
        break;
      case "Newest":
        sortedProducts.sort((a, b) => b["createdAt"].compareTo(a["createdAt"]));
        break;
    }
    return sortedProducts;
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final bool isSmallScreen = screenWidth < 600;
    final sortedProducts = getSortedProducts();

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: Text(
          "${widget.category}",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 22,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4CAF50), Color(0xFF81C784)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: () {
              _showSortOptions(context);
            },
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(isSmallScreen ? 16.0 : 24.0),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: GridView.builder(
            key: ValueKey(selectedSort), // Ensure animation on sort change
            itemCount: sortedProducts.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: isSmallScreen ? 2 : 3,
              mainAxisExtent: isSmallScreen ? 220 : 240,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemBuilder: (context, index) {
              final product = sortedProducts[index];
              return GestureDetector(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    "/productDetail",
                    arguments: product,
                  );
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  transform: Matrix4.identity()..scale(1.0),
                  child: Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Hero(
                          tag: product["name"]!,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(16),
                            ),
                            child: Image.network(
                              product["image"]!,
                              fit: BoxFit.cover,
                              height: isSmallScreen ? 120 : 140,
                              width: double.infinity,
                              errorBuilder: (context, error, stackTrace) =>
                                  Container(
                                    color: Colors.grey.shade200,
                                    child: const Icon(Icons.error, size: 50),
                                  ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product["name"]!,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: isSmallScreen ? 14 : 16,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "\$${product["price"].toStringAsFixed(2)}",
                                style: TextStyle(
                                  color: const Color(0xFF4CAF50),
                                  fontWeight: FontWeight.w600,
                                  fontSize: isSmallScreen ? 14 : 16,
                                ),
                              ),
                              if (widget.userRole == 'buyer')
                                Align(
                                  alignment: Alignment.bottomRight,
                                  child: IconButton(
                                    icon: const Icon(
                                      Icons.add_shopping_cart,
                                      color: Color(0xFF4CAF50),
                                    ),
                                    onPressed: () {
                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(
                                          content: Text(
                                            "${product["name"]} added to cart",
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _showSortOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Sort By",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 12),
              ListTile(
                title: const Text("Newest"),
                trailing: selectedSort == "Newest"
                    ? const Icon(Icons.check, color: Color(0xFF4CAF50))
                    : null,
                onTap: () {
                  setState(() {
                    selectedSort = "Newest";
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text("Price: Low to High"),
                trailing: selectedSort == "Low"
                    ? const Icon(Icons.check, color: Color(0xFF4CAF50))
                    : null,
                onTap: () {
                  setState(() {
                    selectedSort = "Low";
                  });
                  Navigator.pop(context);
                },
              ),
              ListTile(
                title: const Text("Price: High to Low"),
                trailing: selectedSort == "High"
                    ? const Icon(Icons.check, color: Color(0xFF4CAF50))
                    : null,
                onTap: () {
                  setState(() {
                    selectedSort = "High";
                  });
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
