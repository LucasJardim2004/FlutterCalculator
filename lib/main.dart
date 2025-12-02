import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const Calculator());
}

class Calculator extends StatefulWidget {
  const Calculator({super.key});

  @override
  State<Calculator> createState() => _CalculatorState();
}

class _CalculatorState extends State<Calculator> {
  var firstNumber;
  var secondNumber;
  double result = 0;

  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(

        appBar: AppBar(
          title: const Text('Calculator'), 
          centerTitle: true),
          
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              TextField(
                controller: firstController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*$'))],
                decoration: const InputDecoration(
                  labelText: 'First Number',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    firstNumber = double.tryParse(value);
                  });
                },
              ),

              const SizedBox(height: 16),

              TextField(
                controller: secondController,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'^-?\d*\.?\d*$'))],
                decoration: const InputDecoration(
                  labelText: 'Second Number',
                  border: OutlineInputBorder(),
                ),
                onChanged: (value) {
                  setState(() {
                    secondNumber = double.tryParse(value);
                  });
                },
              ),

              const SizedBox(height: 16),
              
              ButtonBar(
                alignment: MainAxisAlignment.center, 
                children: <Widget>[
                  FloatingActionButton(
                    child: const Icon(Icons.add),
                    onPressed: () {
                      setState(() {
                        result = firstNumber + secondNumber;
                      });
                    },
                  ),
                  FloatingActionButton(
                    child: const Icon(Icons.remove), 
                    onPressed: () {
                      setState(() {
                        result = firstNumber - secondNumber;
                      });
                    },
                  ),
                  FloatingActionButton(
                    child: const Icon(Icons.clear),
                    onPressed: () {
                      setState(() {
                        result = firstNumber * secondNumber;
                      });
                    },
                  ),
                  FloatingActionButton(
                    child: const Icon(Icons.percent),
                    onPressed: () {
                      setState(() {
                        result = firstNumber / secondNumber;
                      });
                    },
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Text('Resultado: $result'),

              const SizedBox(height: 50),

              FloatingActionButton(
                child: const Icon(Icons.clear_all),
                onPressed: () {
                  setState(() {
                    firstNumber = null;
                    secondNumber = null;
                    result = 0;      
                    firstController.clear();
                    secondController.clear();
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
