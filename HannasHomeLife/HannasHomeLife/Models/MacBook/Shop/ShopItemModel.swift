//
//  ShopItems.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 14.10.25.
//

import Foundation
import SwiftData

@Model
class ShopItemModel: Identifiable {
    
    var id: UUID = UUID()
    var image: String
    var previewImage: String
    var isInCart: Bool = false
    var isBought: Bool = false
    var isEquipped: Bool = false
    var category: ClothesItemCategory
    var price: Int { category.rawValue }
    
    
    init(image: String,
         previewImage: String,
         isInCart: Bool = false,
         isBought: Bool = false,
         isEquipped: Bool = false,
         category: ClothesItemCategory) {
        self.image = image
        self.previewImage = previewImage
        self.isInCart = isInCart
        self.isBought = isBought
        self.isEquipped = isEquipped
        self.category = category
    }
    
}
