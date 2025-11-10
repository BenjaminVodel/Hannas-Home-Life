//
//  TaschenRechnerModel.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 05.10.25.
//

import Foundation

struct CalculatorModel: Identifiable {
    let id = UUID()
    var operatorSymbol: String
    var number: String
}
