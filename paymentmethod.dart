import 'package:flutter/material.dart';
import 'package:flutter_application_1/views/screens/addcard.dart';

class PaymentMethods extends StatefulWidget {
  const PaymentMethods({super.key});

  @override
  State<PaymentMethods> createState() => _PaymentMethodsState();
}

class _PaymentMethodsState extends State<PaymentMethods> {
  final List<Map<String, String>> _cards = [];

  void _addCard() async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => const AddCardDialog(),
    );

    if (result != null) {
      setState(() {
        _cards.add(result);
      });
    }
  }

  void _deleteCard(int index) {
    setState(() {
      _cards.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7E5DC),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4CFC3),
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF3D3D3D)),
        title: const Text(
          'Payment Methods',
          style: TextStyle(
            color: Color(0xFF3D3D3D),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Your Cards",
              style: TextStyle(
                fontSize: 16,
                color: Color(0xFFB88C73),
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 16),
            if (_cards.isEmpty)
              Center(
                child: Text(
                  "No cards saved yet.",
                  style: TextStyle(color: Colors.grey[700]),
                ),
              )
            else
              ..._cards.asMap().entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _buildGlassCard(
                    brand: entry.value['brand']!,
                    cardNumber: entry.value['number']!,
                    expiry: entry.value['expiry']!,
                    onDelete: () => _deleteCard(entry.key),
                  ),
                ),
              ),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD4AF37),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: _addCard,
                icon: const Icon(Icons.add_card_rounded, size: 20),
                label: const Text(
                  "Add Payment Method",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGlassCard({
    required String brand,
    required String cardNumber,
    required String expiry,
    required VoidCallback onDelete,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 12,
            offset: Offset(2, 6),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        leading: Icon(
          brand == "Visa" ? Icons.credit_card : Icons.payment,
          color: const Color(0xFF3D3D3D),
          size: 28,
        ),
        title: Text(
          "$brand $cardNumber",
          style: const TextStyle(
            fontSize: 15,
            color: Color(0xFF3D3D3D),
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          "Expires $expiry",
          style: const TextStyle(
            color: Colors.black54,
            fontSize: 13,
          ),
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
          onPressed: onDelete,
        ),
      ),
    );
  }
}
