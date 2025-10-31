import 'package:demoo/Utils/Color.dart';
import 'package:flutter/material.dart';
import 'package:demoo/models/model.dart'; // Import Model

// Mock Order Data structure 
class OrderDetailModel {
  final String id;
  final String date;
  final double total;
  final String status;
  final List<Map<String, dynamic>> items;
  final Map<String, dynamic> shippingAddress;
  final String paymentMethod;

  OrderDetailModel({
    required this.id,
    required this.date,
    required this.total,
    required this.status,
    required this.items,
    required this.shippingAddress,
    required this.paymentMethod,
  });
}

// Mock Sample Data
final OrderDetailModel mockOrder = OrderDetailModel(
  id: '#PUMA-100234',
  date: 'Oct 29, 2025',
  total: 144.99,
  status: 'Delivered',
  items: [
    {'name': 'Puma Black Running Shoes', 'price': 120.00, 'qty': 1, 'size': 'XL', 'color': 'Black', 'image': 'assets/images/p1.png'},
    {'name': 'Puma Essential Socks', 'price': 9.99, 'qty': 2, 'size': 'M', 'color': 'White', 'image': 'assets/images/dummy_sock.png'},
  ],
  shippingAddress: {
    'name': 'John Doe',
    'street': '123 Main St',
    'city': 'Anytown, CA 90210',
    'phone': '+1 555-123-4567',
  },
  paymentMethod: 'Visa ending in 4242',
);


class OrderDetailsPage extends StatelessWidget {
  final OrderDetailModel order;
  
  const OrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    Color statusColor;
    switch (order.status) {
      case 'Delivered': statusColor = Colors.green; break;
      case 'Shipped': statusColor = Colors.blue; break;
      default: statusColor = PUMASecondaryColor;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Details', style: TextStyle(color: PUMAPrimaryColor)),
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          // --- Order Status and ID ---
          _buildStatusHeader(statusColor),
          const SizedBox(height: 20),

          // --- Product List ---
          _buildSectionTitle('Items Ordered (${order.items.length})'),
          ...order.items.map((item) => _buildOrderItemTile(item)),
          const Divider(height: 30),

          // --- Shipping Information ---
          _buildSectionTitle('Shipping Information'),
          _buildAddressCard(),
          
          const Divider(height: 30),

          // --- Payment and Total Summary ---
          _buildSectionTitle('Payment & Summary'),
          _buildSummaryRow('Payment Method', order.paymentMethod),
          _buildSummaryRow('Subtotal', '\$${(order.total - 15.00).toStringAsFixed(2)}'),
          _buildSummaryRow('Shipping Fee', '\$15.00'),
          const Divider(height: 10),
          _buildSummaryRow('Total Amount', '\$${order.total.toStringAsFixed(2)}', isTotal: true),
        ],
      ),
    );
  }

  Widget _buildStatusHeader(Color statusColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          order.status,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: statusColor,
          ),
        ),
        const SizedBox(height: 4),
        Text('Order ID: ${order.id}', style: const TextStyle(color: Colors.grey)),
        Text('Order Date: ${order.date}', style: const TextStyle(color: Colors.grey)),
      ],
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: PUMAPrimaryColor,
        ),
      ),
    );
  }

  Widget _buildOrderItemTile(Map<String, dynamic> item) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image placeholder
          Container(
            width: 60, height: 60,
            decoration: BoxDecoration(
              color: fbackgroundColor2,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.grey.shade200)
            ),
            child: const Icon(Icons.shopping_bag_outlined, color: Colors.black54),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text('Qty: ${item['qty']} | Size: ${item['size']}', style: const TextStyle(color: Colors.grey, fontSize: 13)),
              ],
            ),
          ),
          Text('\$${item['price'].toStringAsFixed(2)}', style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _buildAddressCard() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(order.shippingAddress['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(order.shippingAddress['street']!),
            Text(order.shippingAddress['city']!),
            const SizedBox(height: 8),
            Text('Phone: ${order.shippingAddress['phone']!}', style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String title, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
              color: isTotal ? PUMAPrimaryColor : Colors.grey.shade700,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: isTotal ? 16 : 14,
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
              color: PUMAPrimaryColor,
            ),
          ),
        ],
      ),
    );
  }
}