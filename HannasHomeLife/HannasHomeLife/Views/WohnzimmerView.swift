//
//  WohnzimmerView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 04.10.25.
//

import SwiftUI
import SwiftData

struct WohnzimmerView: View {
    @EnvironmentObject var outfitViewModel: OutfitViewModel
    @EnvironmentObject var animationViewModel: AnimationViewModel
    @EnvironmentObject var wallPicturesViewModel: WallPicturesViewModel
    @Environment(\.modelContext) var context
    
    @State private var isBigPinned = false
    @State private var isMidPinned = false
    @State private var isSmallPinned = false
    
    
    @State private var bigPicture    = "chloe1"
    @State private var midPicture   = "chloe3"
    @State private var smallPicture   = "chloe2"
    
    let bigPicOption = ["chloe1", "chloe2", "chloe3"]
    let midPicOption = ["chloe1", "chloe2", "chloe3"]
    let smallPicOption = ["chloe1", "chloe2", "chloe3"]
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ZStack {
                    Image("livingRoom")
                        .resizable()
                    
                    // --- MACBOOK ---
                    
                    SkewedRectangle(leftTop: 10, rightTop: 10, leftBottom: 10, rightBottom: 10)
                        .stroke(Color.yellow.opacity(0.4), lineWidth: 7)
                        .frame(width: 80, height: 65)
                        .position(x: 200, y: 450)
                    
                    
                    NavigationLink(destination: MacBookView()) {
                        ZStack {
                            SkewedRectangle(leftTop: 10, rightTop: 10, leftBottom: 10, rightBottom: 10)
                                .fill(Color.white.opacity(0.3))
                            
                        }
                        .frame(width: 80, height: 65)
                    }
                    .buttonStyle(.plain)
                    .position(x: 200, y: 450)
                    
                    // ---CHLOE---
                    Image("chloeKopf")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 50, height: 50)
                        .position(x: 380, y: 480)
                    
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
                    .position(x: 0, y: 400)
                    .scaledToFit()
                    .frame(width: 200)
                    
                    NavigationLink(destination: GirlView()) {
                        ZStack {
                            SkewedRectangle(leftTop: 10, rightTop: 10, leftBottom: 10, rightBottom: 10)
                                .fill(Color.white.opacity(0.3))
                            
                        }
                        .frame(width: 100, height: 450)
                    }
                    .buttonStyle(.plain)
                    .position(x: 95, y: 530)
                    
                    // ---BILDERRAHMEN---
                    AsyncImage(url: URL(string: wallPicturesViewModel.bigPicture)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Image("chloe1")
                            .resizable()
                            .scaledToFill()
                    }
                        .frame(width: 86, height: 140)
                        .opacity(isBigPinned ? 1.0 : 0.8)
                        .clipShape(.rect)
                        .scaleEffect(isBigPinned ? 1.2 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.5), value: isBigPinned)
                        .onTapGesture(count: 2) {
                            isBigPinned.toggle()
                        }
                        .position(x: 211, y: 168)
                    if isBigPinned {
                        if wallPicturesViewModel.bigPicture != "" {
                            Button("Entfernen") {
                                wallPicturesViewModel.bigPicture = ""
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.red)
                            .position(x: 211, y: 240)

                        }
                    }
                
                    
                    AsyncImage(url: URL(string: wallPicturesViewModel.midPicture)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Image("chloe3")
                            .resizable()
                            .scaledToFill()
                    }
                        .frame(width: 40, height: 64)
                        .opacity(isMidPinned ? 1.0 : 0.8)
                        .clipShape(.rect)
                        .scaleEffect(isMidPinned ? 2.1 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.5), value: isMidPinned)
                        .onTapGesture(count: 2) {
                            isMidPinned.toggle()
                        }
                        .position(x: 115, y: 149)
                    
                    if isMidPinned {
                        if wallPicturesViewModel.midPicture != "" {
                            Button("Entfernen") {
                                wallPicturesViewModel.midPicture = ""
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.red)
                            .position(x: 115, y: 200)
                        }
                    }
                    
                    AsyncImage(url: URL(string: wallPicturesViewModel.smallPicture)) { image in
                        image
                            .resizable()
                            .scaledToFill()
                    } placeholder: {
                        Image("chloe2")
                            .resizable()
                            .scaledToFill()
                    }
                        .frame(width: 30, height: 50)
                        .opacity(isSmallPinned ? 1.0 : 0.8)
                        .clipShape(.rect)
                        .scaleEffect(isSmallPinned ? 3.3 : 1.0)
                        .animation(.spring(response: 0.3, dampingFraction: 0.5), value: isSmallPinned)
                        .onTapGesture(count: 2) {
                            isSmallPinned.toggle()
                        }
                        .position(x: 120, y: 237)
                    if isSmallPinned {
                        if wallPicturesViewModel.smallPicture != "" {
                            Button("Entfernen") {
                                wallPicturesViewModel.smallPicture = ""
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.red)
                            .position(x: 120, y: 310)
                        }
                    }
                    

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
    WohnzimmerView()
        .environmentObject(AnimationViewModel())
        .environmentObject(OutfitViewModel())
        .environmentObject(WallPicturesViewModel())
        .modelContainer(for: ShopItemModel.self, inMemory: true)
}
