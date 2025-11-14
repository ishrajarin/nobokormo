import 'package:flutter/material.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  /// Dummy Orders List (You can replace with Firebase data later)
  final List<Map<String, dynamic>> dummyOrders = const [
    {
      "orderId": "#101",
      "status": "Pending",
      "productName": "Handmade Bamboo Basket",
      "quantity": 5,
      "sellerName": "Rahim Uddin",
      "sellerPhone": "+8801788-123456",
      "sellerEmail": "rahim.seller@example.com",
      "sellerLocation": "Khagrachari, Bangladesh",
    },
    {
      "orderId": "#102",
      "status": "Shipped",
      "productName": "Tribal Weaving Shawl",
      "quantity": 2,
      "sellerName": "Mitu Chakma",
      "sellerPhone": "+8801990-443322",
      "sellerEmail": "mitu.chakma@example.com",
      "sellerLocation": "Rangamati, Bangladesh",
    },
    {
      "orderId": "#103",
      "status": "Delivered",
      "productName": "Clay Water Pot",
      "quantity": 8,
      "sellerName": "Shanto Tripura",
      "sellerPhone": "+8801555-765432",
      "sellerEmail": "shanto.tripura@example.com",
      "sellerLocation": "Bandarban, Bangladesh",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        title: const Text(
          "My Orders",
          style: TextStyle(color: Colors.black87),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      /// ================= BODY =================
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: dummyOrders.length,
        itemBuilder: (context, index) {
          final order = dummyOrders[index];

          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  /// ===== ORDER ID & STATUS =====
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Order ${order['orderId']}",
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _statusColor(order['status']),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          order['status'],
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// ===== PRODUCT NAME =====
                  Text(
                    "Product: ${order['productName']}",
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    "Quantity: ${order['quantity']} pcs",
                    style: const TextStyle(fontSize: 16),
                  ),

                  const SizedBox(height: 16),

                  /// ===== SELLER INFORMATION =====
                  const Text(
                    "Seller Information",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 12),

                  _infoRow(Icons.person, order["sellerName"]),
                  const SizedBox(height: 6),

                  _infoRow(Icons.phone, order["sellerPhone"]),
                  const SizedBox(height: 6),

                  _infoRow(Icons.email_outlined, order["sellerEmail"]),
                  const SizedBox(height: 6),

                  _infoRow(Icons.location_on_outlined, order["sellerLocation"]),

                  const SizedBox(height: 20),

                  /// ===== CONTACT BUTTON =====
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade700,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      onPressed: () {},
                      icon: const Icon(Icons.chat_bubble_outline, color: Colors.white),
                      label: const Text(
                        "Contact Seller",
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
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

  /// Small Icon + Text Row Widget
  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.black54),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
        ),
      ],
    );
  }

  /// Status Color Helper
  Color _statusColor(String status) {
    switch (status) {
      case "Pending":
        return Colors.orange;
      case "Shipped":
        return Colors.blue;
      case "Delivered":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }
}
