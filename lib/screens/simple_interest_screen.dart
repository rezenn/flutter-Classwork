import 'package:flutter/material.dart';

class SimpleInterestScreen extends StatefulWidget {
  const SimpleInterestScreen({super.key});

  @override
  State<SimpleInterestScreen> createState() => _SimpleInterestScreenState();
}

class _SimpleInterestScreenState extends State<SimpleInterestScreen> {
  double principle = 0;
  double rate = 0;
  double time = 0;
  double result = 0;

  final TextEditingController principleController = TextEditingController(
    text: "1000",
  );
  final TextEditingController rateController = TextEditingController(
    text: "10",
  );
  final TextEditingController timeController = TextEditingController(text: "1");

  final _formKey2 = GlobalKey<FormState>();

  void simpleInterest(double principle, double rate, double time) {
    setState(() {
      result = ((principle * time * rate) / 100);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simple Interest "),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Form(
          key: _formKey2,
          child: Column(
            children: [
              SizedBox(
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  controller: principleController,
                  decoration: InputDecoration(
                    labelText: "Enter the principle",
                    hintText: "e.g 10000",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter principle";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  controller: rateController,
                  decoration: InputDecoration(
                    hintText: "e.g 12",
                    labelText: "Enter the rate",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter rate";
                    }
                    return null;
                  },
                ),
              ),
              SizedBox(height: 8),
              SizedBox(
                child: TextFormField(
                  keyboardType: TextInputType.number,
                  controller: timeController,
                  decoration: InputDecoration(
                    labelText: "Enter the time period",
                    hintText: "e.g 6",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Please enter time";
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
                    if (_formKey2.currentState?.validate() == true) {
                      simpleInterest(
                        double.parse(principleController.text),
                        double.parse(timeController.text),
                        double.parse(rateController.text),
                      );
                    }
                    ;
                  },
                  child: Text(
                    "The simple interest  ",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text(
                "The simple intrest is $result",
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
