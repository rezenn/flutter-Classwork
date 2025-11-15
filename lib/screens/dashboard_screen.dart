import 'package:batch_35d_classwork/screens/area_of_circle_screen.dart';
import 'package:batch_35d_classwork/screens/arithmetic_screen.dart';
import 'package:batch_35d_classwork/screens/armstrong_no_screen.dart';
import 'package:batch_35d_classwork/screens/palindrome_no_screen.dart';
import 'package:batch_35d_classwork/screens/simple_interest_screen.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Flutter app"),
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ArithmeticScreen(),
                    ),
                  );
                },
                child: Text("Arithmetic ", style: TextStyle(fontSize: 20)),
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SimpleInterestScreen(),
                    ),
                  );
                },
                child: Text("Simple Interest ", style: TextStyle(fontSize: 20)),
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const AreaOfCircleScrren(),
                    ),
                  );
                },
                child: Text("Area of Circle ", style: TextStyle(fontSize: 20)),
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ArmstrongNoScreen(),
                    ),
                  );
                },
                child: Text(
                  "Armstrong Number ",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
            SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PalindromeNoScreen(),
                    ),
                  );
                },
                child: Text(
                  "Palindrome Number ",
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ),
            SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
