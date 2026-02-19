import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';

void main() {
  runApp(MaterialApp(
    home: SoniyaCalc(),
    debugShowCheckedModeBanner: false,
  ));
}

class SoniyaCalc extends StatefulWidget {
  const SoniyaCalc({super.key});

  @override
  _SoniyaCalcState createState() => _SoniyaCalcState();
}

class _SoniyaCalcState extends State<SoniyaCalc> {
  String displayInput = "";
  String displayResult = "0";
  List<String> mySessionHistory = [];

  void onButtonClick(String value) {
    print("Button Clicked: $value"); 

    setState(() {
      if (value == "AC") {
        displayInput = "";
        displayResult = "0";
      } else if (value == "⌫") {
        if (displayInput.isNotEmpty) {
          displayInput = displayInput.substring(0, displayInput.length - 1);
        }
      } else if (value == "=") {
        if (displayInput.isNotEmpty) {
          try {
            Parser p = Parser();
            Expression exp = p.parse(displayInput);
            ContextModel cm = ContextModel();
            double eval = exp.evaluate(EvaluationType.REAL, cm);
            displayResult = eval.toString();
            mySessionHistory.insert(0, "$displayInput = $displayResult");
            displayInput = displayResult; 
          } catch (e) {
            displayResult = "Error";
          }
        }
      } else {
        displayInput += value;
      }
    });
  }

  Widget customButton(String text, Color bgColor) {
    return Expanded(
      child: Container(
        margin: EdgeInsets.all(6),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: bgColor,
            padding: EdgeInsets.symmetric(vertical: 20),
            elevation: 2, // White background-la buttons thoniyama theriyum
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          ),
          onPressed: () => onButtonClick(text),
          child: Text(
            text,
            style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Unga favorite colors
    Color skyBlue = Colors.lightBlue[300]!;
    Color lightPink = Colors.pink[200]!;
    Color greenColor = Colors.green[600]!;

    return Scaffold(
      backgroundColor: Colors.white, // Inga thaan background-ah White aakiruken
      appBar: AppBar(
        title: Text("Soniya Calculator", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.red[900],
        centerTitle: true,
      ),
      body: Column(
        children: [
          // History Section
          Expanded(
            child: ListView.builder(
              reverse: true,
              padding: EdgeInsets.all(15),
              itemCount: mySessionHistory.length,
              itemBuilder: (ctx, i) => Text(
                mySessionHistory[i],
                style: TextStyle(color: Colors.grey[600], fontSize: 18), // White-la grey text nalla theriyum
                textAlign: TextAlign.right,
              ),
            ),
          ),
          // Display Section
          Container(
            padding: EdgeInsets.all(25),
            alignment: Alignment.centerRight,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(displayInput.isEmpty ? "0" : displayInput, 
                    style: TextStyle(fontSize: 30, color: Colors.black54)), // Black text for white bg
                SizedBox(height: 10),
                Text(displayResult, 
                    style: TextStyle(fontSize: 55, color: Colors.black, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          // Buttons Layout
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(children: [
              Row(children: [
                customButton("AC", greenColor),
                customButton("⌫", lightPink),
                customButton("%", lightPink),
                customButton("/", lightPink)
              ]),
              Row(children: [
                customButton("7", skyBlue), customButton("8", skyBlue), customButton("9", skyBlue),
                customButton("*", lightPink)
              ]),
              Row(children: [
                customButton("4", skyBlue), customButton("5", skyBlue), customButton("6", skyBlue),
                customButton("-", lightPink)
              ]),
              Row(children: [
                customButton("1", skyBlue), customButton("2", skyBlue), customButton("3", skyBlue),
                customButton("+", lightPink)
              ]),
              Row(children: [
                customButton("0", skyBlue),
                customButton(".", lightPink),
                customButton("=", lightPink)
              ]),
            ]),
          ),
        ],
      ),
    );
  }
}