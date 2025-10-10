//
//  ContentView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI

struct SchlafzimmerView: View {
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
                        .allowsHitTesting(false)
                    
                    NavigationLink(destination: KleiderschrankView()) {
                        ZStack {
                            SkewedRectangle(leftTop: -30, rightTop: 10, leftBottom: 80, rightBottom: 20)
                                .fill(Color.white.opacity(0.3))
                            
                        }
                        .contentShape(
                            SkewedRectangle(leftTop: -30, rightTop: 10, leftBottom: 80, rightBottom: 20)
                        )
                        .frame(width: 90, height: 350)
                    }
                    .buttonStyle(.plain)
                    .position(x: 80, y: 270)
                    
                    // --- GIRL  ---
                    SkewedRectangle(leftTop: 40, rightTop: 10, leftBottom: 10, rightBottom: 10)
                        .stroke(Color.yellow.opacity(0.4), lineWidth: 7)
                        .frame(width: 200, height: 290)
                        .position(x: 280, y: 150)
                        .allowsHitTesting(false) // ← blockiert keine Taps
                    
                        Image("fullGirl")
                            .resizable()
                            .scaledToFit()
                            .position(x: 200, y: 520)
                            .allowsHitTesting(false)
                
                    NavigationLink(destination: GirlView()) {
                        ZStack {
                            SkewedRectangle(leftTop: 10, rightTop: 10, leftBottom: 10, rightBottom: 10)
                                .fill(Color.white.opacity(0.3))
                            
                        }
                        .contentShape(
                            SkewedRectangle(leftTop: 10, rightTop: 10, leftBottom: 10, rightBottom: 10)
                        )
                        .frame(width: 100, height: 450)
                    }
                    .buttonStyle(.plain)
                    .position(x: 200, y: 530)

                    
                    // --- TELESKOP ---
                    NavigationLink(destination: TeleskopView()) {
                        ZStack {
                            SkewedRectangle(leftTop: 40, rightTop: 10, leftBottom: -10, rightBottom: 10)
                                .fill(Color.white.opacity(0.3))
                            
                        }
                        .contentShape(
                            SkewedRectangle(leftTop: 40, rightTop: 10, leftBottom: -10, rightBottom: 10)
                        )
                        .frame(width: 200, height: 290)
                    }
                    .buttonStyle(.plain)
                    .position(x: 280, y: 150)
                    
                    
                    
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
    }
}

#Preview {
    SchlafzimmerView()
}
