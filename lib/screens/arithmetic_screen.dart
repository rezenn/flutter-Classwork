import 'package:flutter/material.dart';

class ArithmeticScreen extends StatefulWidget {
  const ArithmeticScreen({super.key});

  @override
  State<ArithmeticScreen> createState() => _ArithmeticScreenState();
}

class _ArithmeticScreenState extends State<ArithmeticScreen> {
  int first = 0;
  int second = 0;
  int result = 0;

  // Controller
  final TextEditingController firstController = TextEditingController(
    text: "10",
  );
  final TextEditingController secondController = TextEditingController(
    text: "20",
  );

  final _formKey = GlobalKey<FormState>();

  void add(int first, int second) {
    setState(() {
      result = first + second;
    });
  }

  void substract(int first, int second) {
    setState(() {
      result = first - second;
    });
  }

  void multiply(int first, int second) {
    setState(() {
      result = first * second;
    });
  }

  void divide(int first, int second) {
    setState(() {
      result = first ~/ second;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Arithmetic Screen"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              SizedBox(
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  // onChanged: (value) {
                  //   first = int.tryParse(value) ?? 0;
                  // },
                  controller: firstController,
                  decoration: InputDecoration(
                    labelText: "Enter first number",
                    hintText: "e.g 12",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter first number";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  // onChanged: (value) {
                  //   second = int.tryParse(value) ?? 0;
                  // },
                  controller: secondController,
                  decoration: InputDecoration(
                    labelText: "Enter second number",
                    hintText: "e.g 21",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter second number";
                    }
                  },
                ),
              ),
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      add(
                        int.parse(firstController.text),
                        int.parse(secondController.text),
                      );
                    }
                  },
                  child: Text("Sum", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      substract(
                        int.parse(firstController.text),
                        int.parse(secondController.text),
                      );
                    }
                  },
                  child: Text("Substract", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      multiply(
                        int.parse(firstController.text),
                        int.parse(secondController.text),
                      );
                    }
                  },
                  child: Text("Multiply", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState?.validate() == true) {
                      divide(
                        int.parse(firstController.text),
                        int.parse(secondController.text),
                      );
                    }
                  },

                  child: Text("Divide", style: TextStyle(fontSize: 20)),
                ),
              ),
              SizedBox(height: 20),
              Text("The result is : $result ", style: TextStyle(fontSize: 20)),
            ],
          ),
        ),
      ),
    );
  }
}
