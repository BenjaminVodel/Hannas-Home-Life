//
//  NasaBilderTest.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 08.10.25.
//

import SwiftUI

struct NasaBilderTest: View {
    @StateObject private var nasaViewModel = NasaViewModel()
    @State private var currentIndex = 0
    
    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ZStack {
                   
                    if let url = nasaViewModel.currentImageURL {
                        AsyncImage(url: url) { phase in
                            switch phase {
                            case .success(let image):
                                image
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 500)
                                    .clipShape(.circle)
                                    .opacity(0.9)
                                    .animation(.easeInOut, value: currentIndex)
                                    .gesture(
                                        DragGesture()
                                            .onEnded { value in
                                                if value.translation.width < -50 {
                                                    nasaViewModel.nextImage()
                                                } else if value.translation.width > 50 {
                                                    nasaViewModel.prevImage()
                                                }
                                            }
                                    )
                               
                                
                            case .failure:
                                Color.gray
                                    .frame(width: 500)
                                    .clipShape(.circle)
                                    .overlay(Text("Fehler beim Laden"))
                            case .empty:
                                ProgressView()
                            @unknown default:
                                EmptyView()
                            }
                        }
                        if let url = nasaViewModel.currentImageURL {
                            Text(url.absoluteString)
                                .font(.caption)
                                .foregroundStyle(.yellow)
                                .multilineTextAlignment(.center)
                                .padding(.top, 10)
                            
                                .onAppear {
                                    print("🔭 Aktuelle Bild-URL:", url.absoluteString)
                                }
                                .onChange(of: nasaViewModel.currentImageURL) {
                                    newUrl in
                                    if let newUrl {
                                        print("🔭 Aktuelle Bild-URL:", newUrl.absoluteString)
                                    }
                                }
                        }
                        
                        
                    } else {
                        ProgressView("Lade NASA Bilder…")
                    }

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
        .task {
            await nasaViewModel.loadPics()
            if let url = nasaViewModel.currentImageURL {
                print("🔭 Aktuelle Bild-URL:", url.absoluteString)
            }
        }
        
    }
}

#Preview {
    NasaBilderTest()
}
