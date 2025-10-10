//
//  TaschenRechnerModel.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 05.10.25.
//

import Foundation

struct TaschenRechnerModel: Identifiable {
    let id = UUID()
    var operatorSymbol: String
    var zahl: String
}
