import 'package:demoo/Utils/Color.dart';
import 'package:flutter/material.dart';
import 'package:demoo/pages/order_details_page.dart';

// --- GLOBAL MOCK ORDER LIST (Simulates App State) ---
List<Map<String, dynamic>> globalOrders = [
  {
    'id': '#PUMA-100234',
    'date': 'Oct 29, 2025',
    'total': 129.99,
    'status': 'Delivered',
    'items': 2,
    'productName': 'Puma Black Running Shoes',
  },
  {
    'id': '#PUMA-100456',
    'date': 'Oct 15, 2025',
    'total': 75.50,
    'status': 'Shipped',
    'items': 1,
    'productName': 'Puma Essential Tee',
  },
  {
    'id': '#PUMA-100789',
    'date': 'Sep 01, 2024',
    'total': 55.00,
    'status': 'Cancelled',
    'items': 1,
    'productName': 'Puma Fleece Hoodie',
  },
];

// --- PUBLIC METHOD TO ADD NEW ORDERS ---
void addNewOrder(Map<String, dynamic> newOrder) {
  globalOrders.insert(0, newOrder);
}


class OrderPage extends StatefulWidget {
  const OrderPage({super.key});

  @override
  State<OrderPage> createState() => _OrderPageState();
}

class _OrderPageState extends State<OrderPage> {
  
  void _refreshOrders() {
    setState(() {
      // Rebuilds the widget to reflect the updated globalOrders list
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'My Orders',
          style: TextStyle(
            color: PUMAPrimaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        automaticallyImplyLeading: false,
      ),
      body: globalOrders.isEmpty
          ? const Center(
              child: Text(
                'You have no orders yet.',
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: globalOrders.length,
              itemBuilder: (context, index) {
                final order = globalOrders[index];
                return _buildOrderCard(context, order);
              },
            ),
    );
  }
  

  Widget _buildOrderCard(BuildContext context, Map<String, dynamic> order) {
    Color statusColor;
    switch (order['status']) {
      case 'Delivered':
        statusColor = Colors.green;
        break;
      case 'Shipped':
        statusColor = Colors.blue;
        break;
      case 'Cancelled':
        statusColor = PUMASecondaryColor;
        break;
      case 'Pending':
        statusColor = Colors.orange;
        break;
      default:
        statusColor = Colors.grey;
    }

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Order ID and Status Header ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  order['id'],
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: PUMAPrimaryColor,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    order['status'],
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            
            // --- Summary Info (Date) ---
            Text(
              'Order Date: ${order['date']}',
              style: const TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const Divider(height: 20),

            // --- Product/Image Preview Section ---
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Center(
                    child: Icon(Icons.shopping_bag_outlined, size: 30, color: PUMAPrimaryColor.withOpacity(0.7)),
                  ),
                ),
                const SizedBox(width: 12),
                
                // Product Name and Item Count
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order['productName'] ?? 'Multiple Items',
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        order['items'] == 1 
                            ? '1 Item' 
                            : '${order['items']} Items',
                        style: const TextStyle(color: Colors.grey, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
              ],
            ),
            const Divider(height: 24),

            // --- Total Amount and View Details Button ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total:',
                      style: TextStyle(fontWeight: FontWeight.w500, fontSize: 13),
                    ),
                    Text(
                      '\$${order['total'].toStringAsFixed(2)}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: PUMAPrimaryColor,
                      ),
                    ),
                  ],
                ),
                OutlinedButton(
                  onPressed: () {
                    // Navigate to Order Details
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => OrderDetailsPage(order: mockOrder),
                      ),
                    ).then((_) => _refreshOrders());
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: PUMAPrimaryColor,
                    side: const BorderSide(color: PUMAPrimaryColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('View Details'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}