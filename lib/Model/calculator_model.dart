class CalculatorModel {
  final List<String> buttonValue = [
    '', 'C', 'Del', '*', '%',
    '7', '8', '9', '/',
    '4', '5', '6', '-',
    '1', '2', '3', '+',
    '00', '0', ',', '=',
  ];

  List<String> inputValue = [];
  List<String> operations = [];
  List<String> dataStore = [];
  late double _finalValue;

  void countFinalValue(){
    _finalValue = double.tryParse(dataStore[0]) ?? 0;
    double? nextValue;

    for(int i = 0; i < operations.length; i++){
      nextValue = double.tryParse(dataStore[i+1]);

      if(nextValue == null) continue;

      switch(operations[i]){
        case '+':
          _finalValue += nextValue;
          break;
        case '-':
          _finalValue -= nextValue;
          break;
        case '*':
          _finalValue *= nextValue;
          break;
        case '/':
          _finalValue /= nextValue;
          break;
        case '%':
          _finalValue %= nextValue;
          break;
      }
    }
  }

  String getFinalValue() => _finalValue.toString();


}