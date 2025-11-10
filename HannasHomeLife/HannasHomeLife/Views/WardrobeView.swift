//
//  StartScreen.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI
import SwiftData

struct WardrobeView: View {
    
    @Environment(\.modelContext) var context
    @EnvironmentObject var outfitViewModel: OutfitViewModel
    @EnvironmentObject var animationViewModel: AnimationViewModel
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ZStack {
                    Image("wardRobe")
                        .resizable()
                    
                    SkewedRectangle(leftTop: 30, rightTop: 50, leftBottom: 30, rightBottom: 15)
                        .frame(width: 180, height: 420)
                        .position(x: 165, y: 280)
                    
                    // --- BEANIE ---
                    Picker("Hut wählen", selection: $outfitViewModel.selectedBeanie) {
                        ForEach(outfitViewModel.availableBeanies, id: \.id) { item in
                            Text(item.image.capitalized).tag(item)
                        }
                    }
                    .onChange(of: outfitViewModel.selectedBeanie) { newItem in
                        outfitViewModel.select(item: newItem)
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .pickerStyle(.menu)
                    .position(x: 160, y: 180)
                    
                    // --- HAIR ---
                    Picker("Haare wählen", selection: $outfitViewModel.selectedHair) {
                        ForEach(outfitViewModel.availableHairs, id: \.id) { item in
                            Text(item.image.capitalized).tag(item)
                        }
                    }
                    .onChange(of: outfitViewModel.selectedHair) { newItem in
                        outfitViewModel.select(item: newItem)
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .pickerStyle(.menu)
                    .position(x: 165, y: 240)
                    
                    // --- GLASSES ---
                    Picker("Brille wählen", selection: $outfitViewModel.selectedGlasses) {
                        ForEach(outfitViewModel.availableGlasses, id: \.id) { item in
                            Text(item.image.capitalized).tag(item)
                        }
                    }
                    .onChange(of: outfitViewModel.selectedGlasses) { newItem in
                        outfitViewModel.select(item: newItem)
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .pickerStyle(.menu)
                    .position(x: 165, y: 300)
                    
                    // --- NECKLACE ---
                    Picker("Kette wählen", selection: $outfitViewModel.selectedNecklace) {
                        ForEach(outfitViewModel.availableNecklaces, id: \.id) { item in
                            Text(item.image.capitalized).tag(item)
                        }
                    }
                    .onChange(of: outfitViewModel.selectedNecklace) { newItem in
                        outfitViewModel.select(item: newItem)
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .pickerStyle(.menu)
                    .position(x: 165, y: 360)
                    
                    // --- BODY ---
                    Picker("Körper wählen", selection: $outfitViewModel.selectedBody) {
                        ForEach(outfitViewModel.availableBodies, id: \.id) { item in
                            Text(item.image.capitalized).tag(item)
                        }
                    }
                    .onChange(of: outfitViewModel.selectedBody) { newItem in
                        outfitViewModel.select(item: newItem)
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .pickerStyle(.menu)
                    .position(x: 165, y: 420)
                    
                    // --- OUTFIT BILDER ---
                    ZStack {
                        Image(outfitViewModel.selectedBody.image)
                            .resizable()
                        Image("head")
                            .resizable()
                        Image(outfitViewModel.selectedGlasses.image)
                            .resizable()
                        Image(outfitViewModel.selectedHair.image)
                            .resizable()
                        Image(animationViewModel.eyesOpen ? "eyesOpen" : "eyesClosed")
                            .resizable()
                        Image("mouthClosed")
                            .resizable()
                        Image(outfitViewModel.selectedNecklace.image)
                            .resizable()
                        Image(outfitViewModel.selectedBeanie.image)
                            .resizable()
                    }
                    .scaledToFit()
                    .frame(width: 215)
                    .position(x: 330, y: 520)
                    
                    // --- TABBAR SICHTSCHUTZ ---
                    Rectangle()
                        .frame(width: 500, height: 80)
                        .position(x: 200, y: 780)
                    
                    Rectangle()
                        .frame(width: 500, height: 80)
                        .position(x: 200, y: 10)
                }
                .frame(width: 400, height: 800)
            }
        }
        .onAppear {
            outfitViewModel.loadAvailableItems()
            animationViewModel.startBlinking()
        }
        .onDisappear {
            animationViewModel.stopBlinking()
        }
        
    }
}
#Preview {
    do {
        let config = ModelConfiguration(isStoredInMemoryOnly: true)
        let container = try ModelContainer(for: ShopItemModel.self, configurations: config)
        let context = container.mainContext
        return WardrobeView()
            .environmentObject(AnimationViewModel())
            .environmentObject(OutfitViewModel(context: context))
            .modelContainer(container)
    } catch {
        fatalError("Preview konnte nicht erstellt werden: \(error)")
    }
}
