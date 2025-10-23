//
//  GirlView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI
import SwiftData

struct GirlView: View {
    @EnvironmentObject var outfitViewModel: OutfitViewModel
    @EnvironmentObject var animationViewModel: AnimationViewModel
    @Environment(\.modelContext) var context
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            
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
                Image(animationViewModel.mouthOpen ? "mouthOpen" : "mouthClosed")                    .resizable()
                Image(outfitViewModel.selectedNecklace.image)
                    .resizable()
                Image(outfitViewModel.selectedBeanie.image)
                    .resizable()
            }
            .scaledToFit()
            .frame(width: 240)
            .position(x: 330, y: 520)
        }
        .onAppear {
            animationViewModel.startBlinking()
            animationViewModel.startTalking()
        }
        .onDisappear {
            animationViewModel.stopBlinking()
            animationViewModel.stopTalking()
        }
    }
}
#Preview {
    GirlView()
        .environmentObject(AnimationViewModel())
        .environmentObject(OutfitViewModel())
        .modelContainer(for: ShopItemModel.self, inMemory: true)
}
