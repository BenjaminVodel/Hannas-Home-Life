//
//  MacBookView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 04.10.25.
//

import SwiftUI

struct MacBookView: View {
    @EnvironmentObject var picturesViewModel: PicturesViewModel

    @State private var now = Date()
    
    // Jede sek, Signal an Hauptthread, auch während scrollen, sobald View lädt
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm / dd.MM.yy"
        return formatter.string(from: now)
    }
    
    var body: some View {
        NavigationStack {
            VStack {
                ZStack {
                    Color.black.ignoresSafeArea()
                    
                    ZStack {
                        Image("macBook")
                            .resizable()
                        
                        Image(picturesViewModel.background.isEmpty ? "chloe5" : picturesViewModel.background)
                            .resizable()
                            .scaledToFill()
                            .opacity(0.5)
                            .frame(width: 370, height: 320)
                            .clipShape(.rect)
                        
                        VStack(spacing: 50) {
                            HStack(spacing: 60) {
                                VStack {
                                    // ---CALCULTOR VIEW---
                                    NavigationLink(destination: CalculatorView()) {
                                        Image(systemName: "plus.forwardslash.minus").font(.system(size: 50))
                                    }
                                    .buttonStyle(.plain)
                                    Text("Rechner").font(.system(size: 20))
                                }
                                VStack {
                                    Image(systemName: "cloud.sun.fill").font(.system(size: 50))
                                        .foregroundStyle(.red)
                                        .opacity(0.6)
                                    Text("Wetter").font(.system(size: 20))
                                        .foregroundStyle(.red)
                                        .opacity(0.6)
                                        
                                }
                                VStack {
                                    Image(systemName: "bubble.left.and.bubble.right.fill").font(.system(size: 50))
                                        .foregroundStyle(.red)
                                        .opacity(0.6)
                                    Text("Slack").font(.system(size: 20))
                                        .foregroundStyle(.red)
                                        .opacity(0.6)
                                }
                            }
                            HStack(spacing: 60) {
                                // ---PICTURES VIEW---
                                VStack {
                                    NavigationLink(destination: PicturesView()) {
                                        Image(systemName: "photo.on.rectangle.angled").font(.system(size: 50))
                                    }
                                    .buttonStyle(.plain)
                                    Text("Bilder").font(.system(size: 20))
                                }
                                
                                VStack {
                                    Image(systemName: "music.note.list").font(.system(size: 50))
                                        .foregroundStyle(.red)
                                        .opacity(0.6)
                                    Text("Musik").font(.system(size: 20))
                                        .foregroundStyle(.red)
                                        .opacity(0.6)
                                }
                                // ---SHOP VIEW---
                                VStack {
                                    NavigationLink(destination: ShopView()) {
                                        Image(systemName: "cart.fill").font(.system(size: 50))
                                    }
                                    .buttonStyle(.plain)
                                    Text("Shop").font(.system(size: 20))
                                }
                            }
                            
                        }
                        Rectangle()
                            .foregroundStyle(.gray)
                            .frame(width: 364, height: 20)
                            .position(x: 200, y: 250)
                        
                        Image(systemName: "wifi")
                            .position(x: 40, y: 250)
                        
                        Image(systemName: "speaker.wave.3.fill")
                            .position(x: 80, y: 250)
                        
                        Image(systemName: "battery.50")
                            .position(x: 120, y: 250)
                        
                        Image(systemName: "network")
                            .position(x: 160, y: 250)
                        
                        Image(systemName: "magnifyingglass")
                            .position(x: 200, y: 250)
                        
                        Text(dateString)
                            .position(x: 320, y: 250)
                        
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
            // Wenn Signal kommt, bekommt now, neuen Wert
        } .onReceive(timer) { now = $0 }
    }
}
#Preview {
    MacBookView()
        .environmentObject(PicturesViewModel())
}
