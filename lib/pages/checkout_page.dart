import 'package:demoo/Utils/Color.dart';
import 'package:demoo/models/model.dart';
import 'package:demoo/pages/order_page.dart';
import 'package:demoo/pages/cart_page.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

// Access the global cart items list
List<Model> itemsToCheckout = cartItems; 

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  String selectedAddress = 'Home - 123 Main St, Anytown';
  String selectedPayment = 'Visa ending in 4242';
  
  double get subTotal => itemsToCheckout.fold(0.0, (sum, item) => sum + item.price);
  double get shippingFee => 15.0;
  double get total => subTotal + shippingFee;

  void _placeOrder() {
    if (itemsToCheckout.isEmpty) {
       ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Cart is empty. Cannot place order.'), duration: Duration(seconds: 2)),
      );
      return;
    }

    // --- 1. SIMULATE ORDER CREATION ---
    final String newOrderId = '#PUMA-${(globalOrders.length + 100000).toString().substring(1)}';
    final String orderDate = DateFormat('MMM dd, yyyy').format(DateTime.now());
    final String mainProductName = itemsToCheckout.length > 1 
                                 ? '${itemsToCheckout[0].name} and ${itemsToCheckout.length - 1} more'
                                 : itemsToCheckout[0].name;

    final Map<String, dynamic> newOrder = {
      'id': newOrderId,
      'date': orderDate,
      'total': total,
      'status': 'Pending',
      'items': itemsToCheckout.length,
      'productName': mainProductName,
    };

    // Add the new order to the global list (updates OrderPage content)
    addNewOrder(newOrder); 
    
    // --- 2. CRITICAL STEP: CLEAR THE CART ---
    itemsToCheckout.clear();
    
    // --- 3. NAVIGATION ---
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (context) => const OrderPage(),
      ),
      (Route<dynamic> route) => route.isFirst, 
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Order Placed Successfully!'), 
        duration: Duration(seconds: 2),
        backgroundColor: PUMAPrimaryColor,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checkout', style: TextStyle(color: PUMAPrimaryColor)),
        backgroundColor: Colors.white,
        elevation: 0.5,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _buildSectionTitle('1. Delivery Address'),
          _buildAddressSelector(),
          const SizedBox(height: 20),
          
          _buildSectionTitle('2. Payment Method'),
          _buildPaymentSelector(),
          const SizedBox(height: 20),

          _buildSectionTitle('3. Order Summary'),
          _buildSummaryTable(),
        ],
      ),
      bottomNavigationBar: _buildConfirmBar(context),
    );
  }
  
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0, top: 10.0),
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

  Widget _buildAddressSelector() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey.shade300)),
      child: ListTile(
        leading: const Icon(Icons.location_on_outlined, color: PUMAPrimaryColor),
        title: Text(selectedAddress, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: const Text('Change Address'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }

  Widget _buildPaymentSelector() {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(side: BorderSide(color: Colors.grey.shade300)),
      child: ListTile(
        leading: const Icon(Icons.credit_card, color: PUMAPrimaryColor),
        title: Text(selectedPayment, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: const Text('Change Card'),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }

  Widget _buildSummaryTable() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', '\$${subTotal.toStringAsFixed(2)}'),
          _buildSummaryRow('Shipping Fee', '\$${shippingFee.toStringAsFixed(2)}'),
          const Divider(height: 20),
          _buildSummaryRow('Total Amount', '\$${total.toStringAsFixed(2)}', isTotal: true),
        ],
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
              fontWeight: isTotal ? FontWeight.bold : FontWeight.w500,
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

  Widget _buildConfirmBar(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.shade200, blurRadius: 5, spreadRadius: 2),
        ],
      ),
      child: ElevatedButton(
        onPressed: _placeOrder,
        style: ElevatedButton.styleFrom(
          backgroundColor: PUMAPrimaryColor,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        ),
        child: Text(
          'PLACE ORDER (\$${total.toStringAsFixed(2)})',
          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
    );
  }
}