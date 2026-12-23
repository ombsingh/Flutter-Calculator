
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: Calculator(),
    debugShowCheckedModeBanner: false,
  ));
}

class Calculator extends StatefulWidget {
  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {

  TextEditingController num1 = TextEditingController();
  TextEditingController num2 = TextEditingController();

  String result = "";

  void calculate(String operation) {
    double a = double.parse(num1.text);
    double b = double.parse(num2.text);
    double ans = 0;

    setState(() {
      if (operation == "+") {
        ans = a + b;
      }
      else if (operation == "-") {
        ans = a - b;
      }
      else if (operation == "*") {
        ans = a * b;
      }
      else if (operation == "/") {
        ans = a / b;
      }

      result = "Result: $ans";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Simple Calculator"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            TextField(
              controller: num1,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter First Number",
              ),
            ),

            TextField(
              controller: num2,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter Second Number",
              ),
            ),

            SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                ElevatedButton(
                  onPressed: () => calculate("+"),
                  child: Text("+"),
                ),

                ElevatedButton(
                  onPressed: () => calculate("-"),
                  child: Text("-"),
                ),

                ElevatedButton(
                  onPressed: () => calculate("*"),
                  child: Text("*"),
                ),

                ElevatedButton(
                  onPressed: () => calculate("/"),
                  child: Text("/"),
                ),

              ],
            ),

            SizedBox(height: 20),

            Text(
              result,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),
      ),
    );
  }
}