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
    
    @AppStorage("happyPoints") var happyPoints: Int = 0
    @AppStorage("coupon1000Used") var coupon1000Used: Bool = false
    @AppStorage("coupon100Used") var coupon100Used: Bool = false
    
    func totalPrice(for items: [ShopItemModel]) -> Int {
        items.reduce(0) { $0 + $1.price }
    }
    func applyCoupon(code: String) {
        if code == "Happy" && !coupon1000Used {
            happyPoints += 1000
            coupon1000Used = true
        } else if code == "StarChloe" && !coupon100Used {
            happyPoints += 100
            coupon100Used = true
        }
    }
}
