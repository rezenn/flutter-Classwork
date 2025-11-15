import 'package:flutter/material.dart';

class AreaOfCircleScrren extends StatefulWidget {
  const AreaOfCircleScrren({super.key});

  @override
  State<AreaOfCircleScrren> createState() => _AreaOfCircleScrrenState();
}

class _AreaOfCircleScrrenState extends State<AreaOfCircleScrren> {
  double radius = 0;
  double result = 0;

  // Controller
  final TextEditingController radiusController = TextEditingController(
    text: "10",
  );

  final _formKey3 = GlobalKey<FormState>();

  void area(double radius) {
    result = (3.14 * radius * radius);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Area of Circle"),
        backgroundColor: Colors.cyan,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Form(
          key: _formKey3,
          child: Column(
            children: [
              SizedBox(
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  controller: radiusController,
                  decoration: InputDecoration(
                    hintText: "e.g 56",
                    labelText: "Enter the radius",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter a radius";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey3.currentState?.validate() == true) {
                      area(double.parse(radiusController.text));
                    }
                  },
                  child: Text(
                    "Calculate the area",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Text(
                "The area of circle is ${result.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
