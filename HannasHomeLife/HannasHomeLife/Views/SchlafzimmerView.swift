//
//  ContentView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI
import SwiftData

struct SchlafzimmerView: View {
    @EnvironmentObject var outfitViewModel: OutfitViewModel
    @EnvironmentObject var animationViewModel: AnimationViewModel
    @Environment(\.modelContext) var context
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ZStack {
                    // Hintergrund
                    Image("bedRoom")
                        .resizable()
                    
                    // --- KLEIDERSCHRANK ---
                    
                    SkewedRectangle(leftTop: -38, rightTop: 10, leftBottom: 90, rightBottom: 20)
                        .stroke(Color.yellow.opacity(0.4), lineWidth: 7)
                        .frame(width: 110, height: 350)
                        .position(x: 80, y: 270)
                    
                    
                    NavigationLink(destination: KleiderschrankView()) {
                        ZStack {
                            SkewedRectangle(leftTop: -30, rightTop: 10, leftBottom: 80, rightBottom: 20)
                                .fill(Color.white.opacity(0.3))
                            
                        }
                        .frame(width: 90, height: 350)
                    }
                    .buttonStyle(.plain)
                    .position(x: 80, y: 270)
                    
                    
                    // --- TELESKOP ---
                    SkewedRectangle(leftTop: 40, rightTop: 10, leftBottom: 10, rightBottom: 10)
                        .stroke(Color.yellow.opacity(0.4), lineWidth: 7)
                        .frame(width: 200, height: 290)
                        .position(x: 280, y: 150)
                    
                    
                    
                    NavigationLink(destination: TeleskopView()) {
                        ZStack {
                            SkewedRectangle(leftTop: 40, rightTop: 10, leftBottom: -10, rightBottom: 10)
                                .fill(Color.white.opacity(0.3))
                            
                        }
                        .frame(width: 200, height: 290)
                    }
                    .buttonStyle(.plain)
                    .position(x: 280, y: 150)
                    
                    // --- GIRL  ---
                    ZStack {
                        Image(outfitViewModel.selectedBody.image)
                            .resizable()
                        Image("head")
                            .resizable()
                        Image(animationViewModel.eyesOpen ? "eyesOpen" : "eyesClosed")
                            .resizable()
                        Image("mouthClosed")
                            .resizable()
                        Image(outfitViewModel.selectedHair.image)
                            .resizable()
                        Image(outfitViewModel.selectedGlasses.image)
                            .resizable()
                        Image(outfitViewModel.selectedBeanie.image)
                            .resizable()
                        Image(outfitViewModel.selectedNecklace.image)
                            .resizable()
                    }
                    .allowsHitTesting(false)
                    .position(x: 100, y: 400)
                    .scaledToFit()
                    .frame(width: 200)
                    
                    NavigationLink(destination: GirlView()) {
                        ZStack {
                            SkewedRectangle(leftTop: 10, rightTop: 10, leftBottom: 10, rightBottom: 10)
                                .fill(Color.white.opacity(0.3))
                            
                        }
                        .frame(width: 100, height: 440)
                    }
                    .buttonStyle(.plain)
                    .position(x: 195, y: 530)
                    
                    
                    
                    
                    
                    // --- TABBAR SICHTSCHUTZ ---
                    Rectangle()
                        .frame(width: 500, height: 80)
                        .position(x: 200, y: 800)
                    
                    Rectangle()
                        .frame(width: 500, height: 80)
                        .position(x: 200, y: 30)
                }
                .frame(width: 400, height: 800)
            }
        }
        .onAppear {
            animationViewModel.startBlinking()
        }
        .onDisappear {
            animationViewModel.stopBlinking()
        }
    }
}

#Preview {
    SchlafzimmerView()
        .environmentObject(AnimationViewModel())
        .environmentObject(OutfitViewModel())
        .modelContainer(for: ShopItemModel.self, inMemory: true)
}
