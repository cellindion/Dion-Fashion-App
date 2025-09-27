import 'package:flutter/material.dart';

class AddCardDialog extends StatefulWidget {
  const AddCardDialog({super.key});

  @override
  State<AddCardDialog> createState() => _AddCardDialogState();
}

class _AddCardDialogState extends State<AddCardDialog> {
  final _formKey = GlobalKey<FormState>();
  String _brand = "Visa";
  String _number = "";
  String _expiry = "";

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xFFFFF8F2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      title: const Text("Add New Card"),
      content: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              DropdownButtonFormField<String>(
                value: _brand,
                items: const [
                  DropdownMenuItem(value: "Visa", child: Text("Visa")),
                  DropdownMenuItem(value: "Mastercard", child: Text("Mastercard")),
                ],
                onChanged: (value) {
                  setState(() => _brand = value!);
                },
                decoration: const InputDecoration(labelText: "Card Brand"),
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Card Number"),
                keyboardType: TextInputType.number,
                validator: (value) =>
                    value!.length < 16 ? "Enter valid card number" : null,
                onSaved: (value) => _number = value!,
              ),
              TextFormField(
                decoration: const InputDecoration(labelText: "Expiry Date (MM/YY)"),
                keyboardType: TextInputType.datetime,
                validator: (value) =>
                    value!.isEmpty ? "Enter expiry date" : null,
                onSaved: (value) => _expiry = value!,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          child: const Text("Cancel"),
          onPressed: () => Navigator.pop(context),
        ),
        ElevatedButton(
          style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFD4AF37)),
          child: const Text("Save"),
          onPressed: () {
            if (_formKey.currentState!.validate()) {
              _formKey.currentState!.save();
              Navigator.pop(context, {
                "brand": _brand,
                "number": "**** **** **** ${_number.substring(_number.length - 4)}",
                "expiry": _expiry,
              });
            }
          },
        ),
      ],
    );
  }
}
