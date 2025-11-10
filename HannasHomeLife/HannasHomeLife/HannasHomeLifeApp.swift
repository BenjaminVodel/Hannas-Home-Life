//
//  HannasHomeLifeApp.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 06.10.25.
//

import SwiftUI
import SwiftData

@main
struct HannasHomeLifeApp: App {
    @StateObject private var shopViewModel = ShopViewModel()
    @StateObject private var happysViewModel = HappysViewModel()
    @StateObject private var questionViewModel = QuestionViewModel()
    @StateObject private var wallPicturesViewModel = WallPicturesViewModel()
    @StateObject private var picturesViewModel = PicturesViewModel()
    @StateObject private var animationViewModel = AnimationViewModel()
    @StateObject private var outfitViewModel: OutfitViewModel
    
    init() {
        do {
            let container = try ModelContainer(for: ShopItemModel.self)
            _outfitViewModel = StateObject(wrappedValue: OutfitViewModel(context: container.mainContext))
            self.container = container
        } catch {
            fatalError(AppError.modelCreationFailed.rawValue)
        }
    }
    
    let container: ModelContainer
    
    var body: some Scene {
        WindowGroup {
            NavigatorView()
                .environmentObject(shopViewModel)
                .environmentObject(happysViewModel)
                .environmentObject(animationViewModel)
                .environmentObject(questionViewModel)
                .environmentObject(outfitViewModel)
                .environmentObject(picturesViewModel)
                .environmentObject(wallPicturesViewModel)
                .modelContext(container.mainContext)
        }
        .modelContainer(container)
    }
}
