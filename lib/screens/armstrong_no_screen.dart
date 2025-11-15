import 'package:flutter/material.dart';
import 'dart:math';

class ArmstrongNoScreen extends StatefulWidget {
  const ArmstrongNoScreen({super.key});

  @override
  State<ArmstrongNoScreen> createState() => _ArmstrongNoScreenState();
}

class _ArmstrongNoScreenState extends State<ArmstrongNoScreen> {
  bool result = true;
  int armstrong = 0;

  final TextEditingController armstrongController = TextEditingController(
    text: "153",
  );

  final _formKey4 = GlobalKey<FormState>();

  void armstrongNumber(int armstrong) {
    if (armstrong < 0) {
      setState(() {
        result = false;
      });
    }
    final String numberStr = armstrong.toString();
    final int noOfDigits = numberStr.length;
    int sumOfPower = 0;
    int temp = armstrong;

    while (temp > 0) {
      int digit = temp % 10;
      sumOfPower += pow(digit, noOfDigits).toInt();
      temp ~/= 10;
    }

    setState(() {
      result = (sumOfPower == armstrong);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Armstrong number"),
        backgroundColor: Colors.lightGreen,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Form(
          key: _formKey4,
          child: Column(
            children: [
              TextFormField(
                keyboardType: TextInputType.number,
                controller: armstrongController,
                decoration: InputDecoration(
                  hintText: "e.g 153",
                  labelText: "Enter a number",
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please enter a number";
                  }
                  return null;
                },
              ),
              SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey4.currentState?.validate() == true) {
                      armstrongNumber(int.parse(armstrongController.text));
                    }
                  },
                  child: Text(
                    "Check if armstrong number",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text(
                "The number is armstrong : $result",
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
