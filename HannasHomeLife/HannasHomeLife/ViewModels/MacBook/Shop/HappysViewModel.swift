//
//  HappysVM.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 05.10.25.
//

import Foundation
import SwiftUI

@MainActor
class HappysViewModel: ObservableObject {
    
    @AppStorage("happyPoints") var happyPoints: Int = 200
    
    
    func totalPrice(for items: [ShopItemModel]) -> Int {
        items.reduce(0) { $0 + $1.price }
    }
    func applyGutschein(code: String) {
        if code == "Happy" {
            happyPoints += 100
        }
    }
   
   }
