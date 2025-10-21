import 'package:calculator/Model/calculator_model.dart';
import 'package:flutter/material.dart';

class CalculatorController {
  final CalculatorModel model;
  TextEditingController textController = TextEditingController(text: '0');

  CalculatorController(this.model);

  List<String> getButtonsValue(){
    return model.buttonValue;
  }

  void actionController(String value){
    if(value.contains('C')){
      model.inputValue.clear();
      textController.text = '0';

    } else if(value.contains('Del')){
      model.inputValue.removeLast();
      textController.text = model.inputValue.join();

    } else if(
        value.contains('+') ||
        value.contains('-') ||
        value.contains('*') ||
        value.contains('/') ||
        value.contains('%')
    ) {
      model.operations.add(value);
      model.inputValue.add(value);
      textController.text = model.inputValue.join();

      String tempValue = model.inputValue.sublist(0, model.inputValue.length - 1).join();
      model.dataStore.add(tempValue);

    } else if(value.contains('=')){
        String lastNumber = model.inputValue.last;
        int lastOperationIndex = model.inputValue.lastIndexWhere((e) =>
          e == '+' || e == '-' || e == '*' || e == '/' || e == '%'
        );
        if (lastOperationIndex != -1){
          String num = model.inputValue.sublist(lastOperationIndex + 1).join();
          model.dataStore.add(num);
      } else {
          model.dataStore.add(model.inputValue.join());
      }

      model.countFinalValue();
      textController.text = model.getFinalValue();

      model.inputValue.clear();
      model.operations.clear();
      model.dataStore.clear();

    } else {
      model.inputValue.add(value);
      textController.text = model.inputValue.join();

    }
  }

  void setInputValue(value){
    model.inputValue.add(value);
  }

  List<String> getInputValue(){
    return model.inputValue;
  }
}