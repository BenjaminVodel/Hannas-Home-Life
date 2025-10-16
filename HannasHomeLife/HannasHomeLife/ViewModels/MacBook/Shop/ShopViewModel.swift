//
//  ShopViewModel.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 15.10.25.
//

import Foundation
import SwiftData

 @MainActor

class ShopViewModel: ObservableObject {
    
   
    @Published var cartItems: [ShopItemModel] = []
    
    @Published var allItems: [ShopItemModel] = [
        ShopItemModel(image: "body2", previewImage: "body2P", category: .body),
        ShopItemModel(image: "body3", previewImage: "body3P", category: .body),
        ShopItemModel(image: "body4", previewImage: "body4P", category: .body),
        
        ShopItemModel(image: "hair2", previewImage: "hair2P", category: .hair),
        ShopItemModel(image: "hair3", previewImage: "hair3P", category: .hair),
        ShopItemModel(image: "hair4", previewImage: "hair4P", category: .hair),
        
        ShopItemModel(image: "beanie1", previewImage: "beanie1P", category: .beanie),
        ShopItemModel(image: "beanie2", previewImage: "beanie2P", category: .beanie),
        ShopItemModel(image: "beanie3", previewImage: "beanie3P", category: .beanie),
        ShopItemModel(image: "beanie4", previewImage: "beanie4P", category: .beanie),
        
        ShopItemModel(image: "glasses1", previewImage: "glasses1P", category: .glasses),
        ShopItemModel(image: "glasses2", previewImage: "glasses2P", category: .glasses),
        ShopItemModel(image: "glasses3", previewImage: "glasses3P", category: .glasses),
        ShopItemModel(image: "glasses4", previewImage: "glasses4P", category: .glasses),
        
        ShopItemModel(image: "necklace1", previewImage: "necklace1P", category: .necklace),
        ShopItemModel(image: "necklace2", previewImage: "necklace2P", category: .necklace),
        ShopItemModel(image: "necklace3", previewImage: "necklace3P", category: .necklace),
        ShopItemModel(image: "necklace4", previewImage: "necklace4P", category: .necklace)
        
    ]
    
}
