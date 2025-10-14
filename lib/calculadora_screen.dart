import 'package:flutter/material.dart';

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _CalculadoraScreenState();
}

class _CalculadoraScreenState extends State<CalculadoraScreen> {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        children: [
          SizedBox(width: double.infinity, child: Text("123456789", textAlign: TextAlign.right)),
          Row(
            children: [
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
            ],
          ),
          Row(
            children: [
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
            ],
          ),
          Row(
            children: [
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
            ],
          ),
          Row(
            children: [
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
            ],
          ),
          Row(
            children: [
              Expanded(flex: 2, child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
              Expanded(child: FloatingActionButton(onPressed: () {})),
            ],
          ),
        ],
      ),
    );
  }
}
