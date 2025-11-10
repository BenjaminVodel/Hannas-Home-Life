//
//  TaschenRechnerVM.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 05.10.25.
//

import Foundation

@MainActor
class CalculatorViewModel: ObservableObject {
    
    @Published var firstNumber: String = ""
    @Published var numberOperators: [CalculatorModel] = []
    @Published var result: String = ""
    
    func addOperation() {
        numberOperators.append(CalculatorModel(operatorSymbol: "", number: ""))
    }
    
    func calculateResult() {
        guard var resultValue = Double(firstNumber) else {
            result = "Ungültige Eingabe"
            return
        }
        for numberOperator in numberOperators {
            guard let number = Double(numberOperator.number) else {
                result = "Ungültige Zahl"
                return
            }
            switch numberOperator.operatorSymbol {
            case "+": resultValue += number
            case "-": resultValue -= number
            case "*": resultValue *= number
            case "/":
                if number == 0 {
                    result = "Division durch 0"
                    return
                } else {
                    resultValue /= number
                }
            default:
                result = "Unbekannter Operator"
                return
            }
        }
        result = String(resultValue)
    }
}
