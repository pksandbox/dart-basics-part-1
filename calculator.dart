import 'dart:io';

void main() {
  int?wantMore = 0;
  do {
    print("Enter two numbers.");
    print("Enter first number");
    int? numOne = int.tryParse(stdin.readLineSync() ?? '');
    if (numOne == null) {
      print("Invalid Number...terminating");
      break;
    }

    print("Enter second number");
    int? numTwo = int.tryParse(stdin.readLineSync() ?? '');
    if (numTwo == null) {
      print("Invalid Number...terminating");
      break;
    }

    print("Select operation");
    print("Enter 1 for +");
    print("Enter 2 for -");
    print("Enter 3 for *");
    print("Enter 4 for /");
    int? operation = int.tryParse(stdin.readLineSync() ?? '');
    if (operation == null) {
      print("Invalid Operation...terminating");
      break;
    }

    switch (operation) {
      case 1:
        print("Adding - $numOne + $numTwo");
        int result = numOne + numTwo;
        print("$result");
        break;
      case 2:
        print("Subtracting - $numOne - $numTwo");
        int result = numOne - numTwo;
        print("$result");
        break;
      case 3:
        print("Multiplying - $numOne * $numTwo");
        int result = numOne * numTwo;
        print("$result");
        break;
      case 4:
        print("Dividing - $numOne / $numTwo");
        double result = numOne / numTwo;
        print("$result");
        break;
      default:
        print("Invalid operatio");
        break;
    }
    
    print("Do you want to try again ? Enter 1 - YES, 2- - NO");
    wantMore = int.tryParse(stdin.readLineSync() ?? '');

  } while (wantMore == 1);
}
