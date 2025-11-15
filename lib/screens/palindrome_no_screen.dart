import 'package:flutter/material.dart';

class PalindromeNoScreen extends StatefulWidget {
  const PalindromeNoScreen({super.key});

  @override
  State<PalindromeNoScreen> createState() => _PalindromeNoScreenState();
}

class _PalindromeNoScreenState extends State<PalindromeNoScreen> {
  int pali = 0;
  bool result = true;

  final TextEditingController palindromeController = TextEditingController(
    text: "13431",
  );
  final _formKey5 = GlobalKey<FormState>();

  void checkPalindrome(int pali) {
    int reversedNum = 0;
    int temp = pali;
    while (pali > 0) {
      int digit = pali % 10;
      reversedNum = (reversedNum * 10) + digit;
      pali ~/= 10;
    }
    setState(() {
      result = (temp == reversedNum);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Palindrome number"),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: EdgeInsets.all(10),
        child: Form(
          key: _formKey5,
          child: Column(
            children: [
              TextFormField(
                keyboardType: TextInputType.number,
                controller: palindromeController,
                decoration: InputDecoration(
                  hintText: "e.g 39093",
                  labelText: "Enter palindrome number",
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
                    if (_formKey5.currentState?.validate() == true) {
                      checkPalindrome(int.parse(palindromeController.text));
                    }
                  },
                  child: Text(
                    "Check palindrome number",
                    style: TextStyle(fontSize: 20),
                  ),
                ),
              ),
              SizedBox(height: 8),
              Text(
                "The number is palindrome: $result",
                style: TextStyle(fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
