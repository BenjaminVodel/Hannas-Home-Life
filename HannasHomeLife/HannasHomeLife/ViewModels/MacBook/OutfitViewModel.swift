//
//  HannaBuildViewModel.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 12.10.25.
//
import Foundation
import SwiftData
import SwiftUI

@MainActor
class OutfitViewModel: ObservableObject {
    private var context: ModelContext
    
    @Published var availableBodies: [ShopItemModel] = []
    @Published var availableHairs: [ShopItemModel] = []
    @Published var availableBeanies: [ShopItemModel] = []
    @Published var availableGlasses: [ShopItemModel] = []
    @Published var availableNecklaces: [ShopItemModel] = []
    
    @Published var selectedBody: ShopItemModel
    @Published var selectedHair: ShopItemModel
    @Published var selectedBeanie: ShopItemModel
    @Published var selectedGlasses: ShopItemModel
    @Published var selectedNecklace: ShopItemModel
    
    @AppStorage("selectedBodyID") private var selectedBodyID: String = ""
    @AppStorage("selectedHairID") private var selectedHairID: String = ""
    @AppStorage("selectedHatID") private var selectedHatID: String = ""
    @AppStorage("selectedGlassesID") private var selectedGlassesID: String = ""
    @AppStorage("selectedNecklaceID") private var selectedNecklaceID: String = ""
    
    private let defaultItems: [ShopItemModel] = [
        ShopItemModel(image: "body1", previewImage: "empty", isBought: true, isEquipped: false, category: .body),
        ShopItemModel(image: "hair1", previewImage: "empty", isBought: true, isEquipped: false, category: .hair),
        ShopItemModel(image: "empty", previewImage: "empty", isBought: true, isEquipped: false, category: .glasses),
        ShopItemModel(image: "empty", previewImage: "empty", isBought: true, isEquipped: false, category: .necklace),
        ShopItemModel(image: "empty", previewImage: "empty", isBought: true, isEquipped: false, category: .beanie)
    ]
    //GPT empfohlen
    
    convenience init() {
        do {
            let configuration = ModelConfiguration(isStoredInMemoryOnly: true)
            let container = try ModelContainer(for: ShopItemModel.self, configurations: configuration)
            self.init(context: container.mainContext)
        } catch {
            print("Fehler bei Preview-Initialisierung: \(error.localizedDescription)")
            fatalError("Preview konnte OutfitViewModel nicht initialisieren.")
        }
    }
    
    init(context: ModelContext) {
        self.context = context
        
        let bodyStart = defaultItems.first(where: { $0.category == .body })!
        let hairStart = defaultItems.first(where: { $0.category == .hair })!
        let glassesStart = defaultItems.first(where: { $0.category == .glasses })!
        let necklaceStart = defaultItems.first(where: { $0.category == .necklace })!
        let beanieStart = defaultItems.first(where: { $0.category == .beanie })!
        
        self.selectedBody = bodyStart
        self.selectedHair = hairStart
        self.selectedGlasses = glassesStart
        self.selectedNecklace = necklaceStart
        self.selectedBeanie = beanieStart
        
        loadAvailableItems()
    }
    
    
    
    func loadAvailableItems() {
        guard let all = try? context.fetch(FetchDescriptor<ShopItemModel>()) else {
            print(AppError.fetchFailed.rawValue)
            return }
        
        let allBought = all.filter { $0.isBought }
        
        availableBodies = defaultItems.filter { $0.category == .body } +
        allBought.filter { $0.isBought && $0.category == .body }
        
        availableHairs = defaultItems.filter { $0.category == .hair } +
        allBought.filter { $0.isBought && $0.category == .hair }
        
        availableBeanies = defaultItems.filter { $0.category == .beanie } +
        allBought.filter { $0.isBought && $0.category == .beanie }
        
        availableGlasses = defaultItems.filter { $0.category == .glasses } +
        allBought.filter { $0.isBought && $0.category == .glasses }
        
        availableNecklaces = defaultItems.filter { $0.category == .necklace } +
        allBought.filter { $0.isBought && $0.category == .necklace }
        
        restoreSelectedItems()
    }
    
    func select(item: ShopItemModel) {
        switch item.category {
        case .body:
            selectedBody = item
            selectedBodyID = item.id.uuidString
        case .hair:
            selectedHair = item
            selectedHairID = item.id.uuidString
        case .beanie:
            selectedBeanie = item
            selectedHatID = item.id.uuidString
        case .glasses:
            selectedGlasses = item
            selectedGlassesID = item.id.uuidString
        case .necklace:
            selectedNecklace = item
            selectedNecklaceID = item.id.uuidString
        }
    }
    
    private func restoreSelectedItems() {
        if let id = UUID(uuidString: selectedBodyID),
           let match = availableBodies.first(where: { $0.id == id }) {
            selectedBody = match
        }
        if let id = UUID(uuidString: selectedHairID),
           let match = availableHairs.first(where: { $0.id == id }) {
            selectedHair = match
        }
        if let id = UUID(uuidString: selectedHatID),
           let match = availableBeanies.first(where: { $0.id == id }) {
            selectedBeanie = match
        }
        if let id = UUID(uuidString: selectedGlassesID),
           let match = availableGlasses.first(where: { $0.id == id }) {
            selectedGlasses = match
        }
        if let id = UUID(uuidString: selectedNecklaceID),
           let match = availableNecklaces.first(where: { $0.id == id }) {
            selectedNecklace = match
        }
    }
}
