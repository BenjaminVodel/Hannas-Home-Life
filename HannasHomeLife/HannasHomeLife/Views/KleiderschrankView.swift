//
//  StartScreen.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI

struct KleiderschrankView: View {
    
    @State private var bodyName     = "body1"
    @State private var hairName     = "hair1"
    @State private var glassesName  = "empty"
    @State private var necklaceName = "empty"
    @State private var hatName      = "empty"
    
    let bodyOption = ["body1", "body2", "body3", "budy4"]
    let hairOption = ["hair1", "hair2", "hair3", "hair4"]
    let glassesOption = ["empty", "glasses1", "glasses2", "glasses3", "glasses4"]
    let necklaceOption = ["empty", "necklace1", "necklace2", "necklace3", "necklace4"]
    let hatOption = ["empty", "beanie1", "beanie2", "beanie3", "beanie4"]
    
    
    
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ZStack {
                    Image("wardRobe")
                        .resizable()
                    
                    SkewedRectangle(leftTop: 30, rightTop: 50, leftBottom: 30, rightBottom: 15)
                        .frame(width: 180, height: 400)
                        .position(x: 165, y: 270)
                    
                    // --- BEANIE ---
                    
                    Picker("Körper wählen", selection: $hatName) {
                        ForEach(hatOption, id: \.self) { option in
                            Text(option.capitalized)
                                .tag(option)
                        }
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .pickerStyle(.menu)
                    .position(x: 160, y: 180)
                    
                    
                   
                    
                    // --- HAIR ---
                    
                    Picker("Körper wählen", selection: $hairName) {
                        ForEach(hairOption, id: \.self) { option in
                            Text(option.capitalized)
                                .tag(option)
                        }
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .pickerStyle(.menu)
                    .position(x: 165, y: 240)
                    
                    
                    // --- GLASSES ---
                    
                    Picker("Körper wählen", selection: $glassesName) {
                        ForEach(glassesOption, id: \.self) { option in
                            Text(option.capitalized)
                                .tag(option)
                        }
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .background(.black)
                    .pickerStyle(.menu)
                    .position(x: 165, y: 300)
                    
                    // --- NECKLACE ---
                    
                    Picker("Körper wählen", selection: $necklaceName) {
                        ForEach(necklaceOption, id: \.self) { option in
                            Text(option.capitalized)
                                .tag(option)
                        }
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .pickerStyle(.menu)
                    .position(x: 165, y: 360)
                    
                    
                    // --- BODY ---
                    
                    Picker("Körper wählen", selection: $bodyName) {
                        ForEach(bodyOption, id: \.self) { option in
                            Text(option.capitalized)
                                .tag(option)
                        }
                    }
                    .frame(width: 175)
                    .tint(.white)
                    .pickerStyle(.menu)
                    .position(x: 165, y: 420)
                    
                    
                    
                    Image(bodyName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 215)
                        .position(x: 330, y: 520)
                    Image("head")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 215)
                        .position(x: 330, y: 520)
                    Image(glassesName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 215)
                        .position(x: 330, y: 520)
                    Image(hairName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 215)
                        .position(x: 330, y: 520)
                    Image("eyesOpen")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 215)
                        .position(x: 330, y: 520)
                    Image("mouthOpen")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 215)
                        .position(x: 330, y: 520)
                    Image(necklaceName)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 215)
                        .position(x: 330, y: 520)
                    Image(hatName)
                        .resizable()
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
    }
}

#Preview {
    KleiderschrankView()
        .modelContainer(for: ShopItemModel.self, inMemory: true)
}
