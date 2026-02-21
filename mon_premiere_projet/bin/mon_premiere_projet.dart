import 'dart:io';

class RomanConverter {
  // Arabe -> Romain
  static String arabicToRoman(int number) {
    if (number <= 0 || number > 3999) {
      throw ArgumentError("Le nombre doit être entre 1 et 3999.");
    }

    final Map<int, String> romanMap = {
      1000: "M",
      900: "CM",
      500: "D",
      400: "CD",
      100: "C",
      90: "XC",
      50: "L",
      40: "XL",
      10: "X",
      9: "IX",
      5: "V",
      4: "IV",
      1: "I",
    };

    String result = "";

    romanMap.forEach((value, symbol) {
      while (number >= value) {
        result += symbol;
        number -= value;
      }
    });

    return result;
  }

  // Romain -> Arabe
  static int romanToArabic(String roman) {
    final Map<String, int> romanMap = {
      "I": 1,
      "V": 5,
      "X": 10,
      "L": 50,
      "C": 100,
      "D": 500,
      "M": 1000,
    };

    int total = 0;
    int prevValue = 0;

    for (int i = roman.length - 1; i >= 0; i--) {
      int currentValue = romanMap[roman[i].toUpperCase()] ?? 0;

      if (currentValue < prevValue) {
        total -= currentValue;
      } else {
        total += currentValue;
      }

      prevValue = currentValue;
    }

    return total;
  }
}

void main() {
  print("=== Convertisseur Arabe ↔ Romain ===");
  print("1 : Arabe -> Romain");
  print("2 : Romain -> Arabe");
  stdout.write("Choisissez une option (1 ou 2) : ");

  String? choice = stdin.readLineSync();

  if (choice == "1") {
    stdout.write("Entrez un nombre arabe (1 - 3999) : ");
    String? input = stdin.readLineSync();

    try {
      int number = int.parse(input!);
      String roman = RomanConverter.arabicToRoman(number);
      print("Résultat : $roman");
    } catch (e) {
      print("Entrée invalide.");
    }
  } else if (choice == "2") {
    stdout.write("Entrez un nombre romain : ");
    String? input = stdin.readLineSync();

    if (input != null && input.isNotEmpty) {
      int number = RomanConverter.romanToArabic(input);
      print("Résultat : $number");
    } else {
      print("Entrée invalide.");
    }
  } else {
    print("Option invalide.");
  }
}
