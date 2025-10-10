//
//  TeleskopView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI

struct TeleskopView: View {
    @StateObject private var nasaViewModel = NasaViewModel()  // dein ViewModel
    @State private var currentIndex = 0            // bleibt gleich, nur Quelle ändert sich

    var body: some View {
        NavigationStack {
            ZStack {
                Color.black.ignoresSafeArea()
                
                ZStack {
                    Circle()
                        .fill(
                            RadialGradient(
                                gradient: Gradient(stops: [
                                    .init(color: .cyan, location: 0.1),
                                    .init(color: .white.opacity(0.2), location: 0.40),
                                    .init(color: .white.opacity(0.4), location: 0.6),
                                    .init(color: .white.opacity(0.5), location: 0.65),
                                    .init(color: .white.opacity(0.1), location: 0.90)
                                ]),
                                center: .center,
                                startRadius: 200,
                                endRadius: 400
                            )
                        )
                        .frame(width: 700)
                    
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
                                
                            case .failure(_):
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
            await nasaViewModel.loadPics() // lädt die 30 NASA-Bilder
        }
    }
}

#Preview {
    TeleskopView()
}
