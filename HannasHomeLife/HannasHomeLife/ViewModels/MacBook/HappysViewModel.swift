//
//  HappysVM.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 05.10.25.
//

import Foundation

@MainActor
class HappysViewModel: ObservableObject {
    
    @Published var happyPoints: Int = 0
    
    func sale(_ cost: Int) -> Bool {
           if happyPoints >= cost {
               happyPoints -= cost
               return true
           } else {
               return false // ❌ nicht genug Happys
           }
       }

       func earn(_ reward: Int) {
           happyPoints += reward
       }
   }
