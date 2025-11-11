//
//  NavigatorView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI
import SwiftData

struct NavigatorView: View {
    @Environment(\.modelContext) private var context
    @EnvironmentObject private var shopViewModel: ShopViewModel
    @EnvironmentObject private var happysViewModel: HappysViewModel
    @EnvironmentObject var questionViewModel: QuestionViewModel
    @EnvironmentObject var animationViewModel: AnimationViewModel
    @EnvironmentObject var outfitViewModel: OutfitViewModel
    @EnvironmentObject var wallPicturesViewModel: WallPicturesViewModel
    @EnvironmentObject var picturesViewModel: PicturesViewModel
    
    //MARK: GPT KI generiert
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        
        // Hintergrundfarbe
        appearance.backgroundColor = UIColor.black
        
        // Inaktiv
        appearance.stackedLayoutAppearance.normal.iconColor = .lightGray
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.lightGray]
        
        // Aktiv
        appearance.stackedLayoutAppearance.selected.iconColor = .red
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.red]
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ZStack {
                TabView {
                    Tab("Schlafzimmer", systemImage: "house.fill") {
                        BedRoomView()
                    }
                    Tab("Wohnzimmer", systemImage: "house.fill") {
                        LivingRoomView()
                    }
                }
            }
            .onAppear {
                let savedItems = (try? context.fetch(FetchDescriptor<ShopItemModel>())) ?? []
                if savedItems.isEmpty {
                    for it in shopViewModel.allItems {
                        context.insert(it)
                    }
                    try? context.save()
                }
            }
            .frame(width: 400, height: 800)
        }
    }
}
#Preview {
    NavigatorView()
        .environmentObject(HappysViewModel())
        .environmentObject(ShopViewModel())
        .environmentObject(AnimationViewModel())
        .environmentObject(OutfitViewModel())
        .environmentObject(QuestionViewModel())
        .environmentObject(WallPicturesViewModel())
        .environmentObject(PicturesViewModel())
        .modelContainer(for: ShopItemModel.self, inMemory: true)
}
