//
//  HappysVM.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 05.10.25.
//

import Foundation

@MainActor
class HappysViewModel: ObservableObject {
    
    @Published var happyPoints: Int = 200
    
    
    func totalPrice(for items: [ShopItemModel]) -> Int {
        items.reduce(0) { $0 + $1.price }
    }
    // _ wird bei extern Aufruf vm.sale geschrieben
    func sale(_ cost: Int) -> Bool {
           if happyPoints >= cost {
               happyPoints -= cost
               return true
           } else {
               return false
           }
       }

       func earn(_ reward: Int) {
           happyPoints += reward
       }
   }

