import 'package:flutter/material.dart';
import '../model/product.dart';
import 'scanner.dart';

class OrderScreen extends StatefulWidget {
  final Product product;

  OrderScreen({required this.product});

  @override
  _OrderScreenState createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int quantity = 0;
  String customerType = "Retail";
  double total = 0;

  void calculateTotal() {
    if (quantity < widget.product.moq) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Minimum order is ${widget.product.moq}")),
      );
      return;
    }

    double price = widget.product.price;

    if (customerType == "Dealer") {
      price *= 0.8;
    }

    setState(() {
      total = price * quantity;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Place Order")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: ListTile(
                title: Text(widget.product.name),
                subtitle: Text("₹${widget.product.price} | MOQ ${widget.product.moq}"),
                trailing: IconButton(
                  icon: Icon(Icons.qr_code),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ScannerScreen()),
                    );
                  },
                ),
              ),
            ),

            SizedBox(height: 20),

            TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Quantity",
                border: OutlineInputBorder(),
              ),
              onChanged: (val) {
                quantity = int.tryParse(val) ?? 0;
              },
            ),

            SizedBox(height: 20),

            DropdownButton<String>(
              value: customerType,
              isExpanded: true,
              items: ["Retail", "Dealer"]
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (val) => setState(() => customerType = val!),
            ),

            SizedBox(height: 20),

            ElevatedButton(
              onPressed: calculateTotal,
              child: Text("Place Order"),
            ),

            SizedBox(height: 20),

            Text("Total: ₹$total",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}