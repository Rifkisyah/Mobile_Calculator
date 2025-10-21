import 'package:calculator/Controller/calculator_controller.dart';
import 'package:calculator/Model/calculator_model.dart';
import 'package:flutter/material.dart';

class CalculatorView extends StatefulWidget {
  const CalculatorView({super.key});

  @override
  CalculatorViewState createState() => CalculatorViewState();
}

class CalculatorViewState extends State<StatefulWidget> {
  late CalculatorController controller;
  late List<String> itemsButton = [];

  @override
  void initState() {
    super.initState();
    controller = CalculatorController(CalculatorModel());
  }

  @override
  Widget build(BuildContext context) {
    itemsButton = controller.getButtonsValue();

    return Scaffold(
      backgroundColor: Color.fromARGB(255, 0, 0, 0),
      appBar: AppBar(
        title: Text(
          'Kalkulator',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Color.fromARGB(255, 0, 0, 0),
      ),
      body: CustomScrollView(
        slivers: [
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index){
                return TextField(
                  controller: controller.textController,
                  readOnly: true,
                  textAlign: TextAlign.right,
                  decoration: InputDecoration(
                    enabledBorder: UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.white,
                        width: 2.0,
                      )
                    ),
                    contentPadding: EdgeInsets.symmetric(vertical: 30.0, horizontal: 20.0),
                  ),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 50,
                  ),
                );
              },
              childCount: 1,
            ),
          ),
          SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 0.1,
              crossAxisSpacing: 0.1,
              childAspectRatio: 1,
            ),
            delegate: SliverChildBuilderDelegate(
              (BuildContext context, int index){
                return InkWell(
                  onTap: () {
                    setState(() {
                      controller.actionController(itemsButton[index + 1]);
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.only(top: 5, left: 5,right: 5),
                    color: Colors.black38,
                    child: Center(
                    child: Text(
                    itemsButton[index + 1],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                        color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                );
              },
              childCount: itemsButton.length - 1,
            )
          ),
        ],
      ),
    );
  }


}