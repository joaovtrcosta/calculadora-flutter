import 'package:flutter/material.dart';

class CalculadoraScreen extends StatefulWidget {
  const CalculadoraScreen({super.key});

  @override
  State<CalculadoraScreen> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<CalculadoraScreen> {
  String display = "";
  double num1 = 0;
  double num2 = 0;
  String operation = "";

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Expanded(
              child: Container(
                alignment: Alignment.bottomRight,
                padding: const EdgeInsets.only(right: 20, bottom: 10),
                child: Text(
                  display,
                  style: const TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.w300,
                    color: Colors.white,
                    decoration: TextDecoration.none,
                  ),
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text(
                        "AC",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.grey,
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display = "";
                          num1 = 0;
                          num2 = 0;
                          operation = "";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text(
                        "+/-",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.grey,
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          if (display.isNotEmpty) {
                            if (display.startsWith("-")) {
                              display = display.substring(1);
                            } else {
                              display = "-$display";
                            }
                          }
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text(
                        "%",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.grey,
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          if (display.isNotEmpty) {
                            double value = double.tryParse(display) ?? 0;
                            display = (value / 100).toString();
                          }
                        });
                      },
                    ),
                  ),
                ),

                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text(
                        "/",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.orange,
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          num1 = double.parse(display);
                          operation = "/";
                          display = "";
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text("7", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display += "7";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text("8", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display += "8";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text("9", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display += "9";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text(
                        "x",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.orange,
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          num1 = double.parse(display);
                          operation = "x";
                          display = "";
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text("4", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display += "4";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text("5", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display += "5";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text("6", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display += "6";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text(
                        "-",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.orange,
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          num1 = double.parse(display);
                          operation = "-";
                          display = "";
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text("1", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display += "1";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text("2", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display += "2";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text("3", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          display += "3";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    width: 80,
                    height: 80,
                    child: FloatingActionButton(
                      child: Text(
                        "+",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.orange,
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          num1 = double.parse(display);
                          operation = "+";
                          display = "";
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  flex: 2,
                  child: Container(
                    height: 80,
                    margin: EdgeInsets.only(right: 8),
                    child: FloatingActionButton(
                      child: Text("0", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: StadiumBorder(), 
                      onPressed: () {
                        setState(() {
                          display += "0";
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: 80,
                    child: FloatingActionButton(
                      child: Text(".", style: TextStyle(fontSize: 20)),
                      foregroundColor: Colors.white,
                      backgroundColor: const Color.fromARGB(255, 65, 65, 65),
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          if (!display.contains(".")) {
                            display += ".";
                          }
                        });
                      },
                    ),
                  ),
                ),
                Expanded(
                  child: SizedBox(
                    height: 80,
                    child: FloatingActionButton(
                      child: Text(
                        "=",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      foregroundColor: Colors.white,
                      backgroundColor: Colors.orange,
                      shape: CircleBorder(),
                      onPressed: () {
                        setState(() {
                          num2 = double.parse(display);
                          double result = 0;

                          switch (operation) {
                            case "+":
                              result = num1 + num2;
                              break;
                            case "-":
                              result = num1 - num2;
                              break;
                            case "x":
                              result = num1 * num2;
                              break;
                            case "/":
                              if (num2 == 0) {
                                display = "Erro";
                                return;
                              } else {
                                result = num1 / num2;
                              }
                              break;
                          }

                          if (result % 1 == 0) {
                            display = result.toInt().toString();
                          } else {
                            display = result.toString();
                          }

                          operation = "";
                        });
                      },
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
