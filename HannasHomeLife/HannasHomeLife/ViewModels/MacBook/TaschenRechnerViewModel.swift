//
//  TaschenRechnerVM.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 05.10.25.
//

import Foundation

@MainActor
class TaschenRechnerViewModel: ObservableObject {
    
    @Published var ersteZahl: String = ""
    @Published var zahlenOperatoren: [TaschenRechnerModel] = []
    @Published var ergebnis: String = ""
    
    func rechnungHinuzfugen() {
        zahlenOperatoren.append(TaschenRechnerModel(operatorSymbol: "", zahl: ""))
    }
    func berechneErgebnis() {
        guard var result = Double(ersteZahl) else {
            ergebnis = "Ungültige Eingabe"
            return
        }
        
        for zahlOperator in zahlenOperatoren {
            guard let zahl = Double(zahlOperator.zahl) else {
                ergebnis = "Ungültige Zahl"
                return
            }
            
            switch zahlOperator.operatorSymbol {
            case "+": result += zahl
            case "-": result -= zahl
            case "*": result *= zahl
            case "/":
                if zahl == 0 {
                    ergebnis = "Division durch 0"
                    return
                } else {
                    result /= zahl
                }
            default:
                ergebnis = "Unbekannter Operator"
                return
            }
        }
        
        ergebnis = String(result)
    }
}
