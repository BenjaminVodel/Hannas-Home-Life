//
//  HappyPictures.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 07.10.25.
//

import SwiftUI

struct HappyPicturesView: View {
    @StateObject private var pexelsViewModel = PexelsViewModel()
    
    @EnvironmentObject private var happysViewModel: HappysViewModel
    @EnvironmentObject var wallPicturesViewModel: WallPicturesViewModel
    
    @State private var showHomepage = false
    @State private var showCart = false
    @State private var showAll = true
    @State private var selectedImageURL: URL?
    @State private var now = Date()
    
    let cols = Array(repeating: GridItem(.flexible(), spacing: 10), count: 3)
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm / dd.MM.yy"
        return formatter.string(from: now)
    }
    
    var body: some View {
        
        GeometryReader { geometry in
            let w = geometry.size.width
            let h = geometry.size.height
            
            if showHomepage {
                HomepageView()
            } else if showCart {
                CartView()
            } else {
                ZStack {
                    ShopStatusBarView(dateText: dateString, barColor: .gray)
                        .zIndex(1)
                    ZStack(alignment: .top) {
                        ShopGradientView(width: w * (400/400), height: h * (640/800))
                        
                        VStack {
                            Button {
                                showHomepage = true
                            } label: {
                                Text("Happy Shop")
                                    .foregroundStyle(.yellow)
                                    .font(.system(size: h * (40/800)))
                                    .padding(.top, h * (20/800))
                            }
                            
                            Text("\(happysViewModel.happyPoints) Happys")
                                .font(.system(size: h * (25/800)))
                                .padding(.bottom, h * (4/800))
                            
                            Button {
                                showCart = true
                            } label: {
                                Image(systemName: "cart.fill")
                                    .foregroundStyle(.black)
                                    .font(.system(size: h * (40/800)))
                            }
                            HStack(spacing: 3) {
                                Text("Von")
                                Link("Pexels", destination: URL(string: "https://www.pexels.com/de-de/")!)
                                    .foregroundStyle(.blue)
                                    .underline()
                                Text("zur Verfügung gestellte Fotos")
                            }
                            .font(.system(size: 20))
                            if selectedImageURL == nil {
                                Button {
                                    Task {
                                        await pexelsViewModel.loadPics(count: 9)
                                    }
                                } label: {
                                    Text("Neu laden")
                                        .font(.system(size: 20))
                                }
                            } else {
                                Button("Zurück zu allen Bildern") {
                                    selectedImageURL = nil
                                }
                                .font(.system(size: 20))
                            }
                            if let selectedURL = selectedImageURL {
                                VStack {
                                    
                                    AsyncImage(url: selectedURL) { phase in
                                        switch phase {
                                        case .success(let image):
                                            image
                                                .resizable()
                                                .scaledToFill()
                                                .frame(width: w * 0.5, height: h * 0.4)
                                                .cornerRadius(15)
                                                .clipShape(.rect)
                                        case .empty:
                                            ProgressView()
                                                .frame(width: w * 0.5, height: h * 0.4)
                                        case .failure:
                                            Rectangle()
                                                .fill(Color.gray)
                                                .frame(width: w * 0.5, height: h * 0.4)
                                                .overlay(Text("Fehler beim Laden"))
                                        @unknown default:
                                            EmptyView()
                                        }
                                    }
                                }
                                Text("Für 10 Happys, Bild kaufen.")
                                
                                HStack(spacing: 20) {
                                    Button("Klein") {
                                        happysViewModel.happyPoints -= 10
                                        wallPicturesViewModel.buyPicture(imageURL: selectedURL.absoluteString, category: "small")
                                    }
                                    .disabled(selectedImageURL == nil || wallPicturesViewModel.smallPicture == selectedURL.absoluteString)
                                    .buttonStyle(.borderedProminent)
                                    
                                    Button("Mittel") {
                                        happysViewModel.happyPoints -= 10
                                        wallPicturesViewModel.buyPicture(imageURL: selectedURL.absoluteString, category: "mid")
                                    }
                                    .disabled(selectedImageURL == nil || wallPicturesViewModel.midPicture == selectedURL.absoluteString)
                                    .buttonStyle(.borderedProminent)
                                    
                                    Button("Groß") {
                                        happysViewModel.happyPoints -= 10
                                        wallPicturesViewModel.buyPicture(imageURL: selectedURL.absoluteString, category: "big")
                                    }
                                    .disabled(selectedImageURL == nil || wallPicturesViewModel.bigPicture == selectedURL.absoluteString)
                                    .buttonStyle(.borderedProminent)
                                }
                                
                                if let message = pexelsViewModel.errorMessage {
                                    VStack(spacing: 12) {
                                        Text(message)
                                            .font(.title3)
                                            .multilineTextAlignment(.center)
                                            .padding()

                                        Button("Erneut versuchen") {
                                            Task {
                                                await pexelsViewModel.loadPics(count: 9)
                                            }
                                        }
                                        .buttonStyle(.borderedProminent)
                                    }
                                } else if pexelsViewModel.images.isEmpty {
                                    VStack(spacing: 12) {
                                        Text("Keine Bilder gefunden.")
                                            .font(.title3)
                                        
                                        Button("Neu laden") {
                                            Task {
                                                await pexelsViewModel.loadPics(count: 9)
                                            }
                                        }
                                        .buttonStyle(.borderedProminent)
                                    }
                                }
                            } else {
                                TextField("Suchbegriff eingeben", text: $pexelsViewModel.searchTerm)
                                    .textFieldStyle(.roundedBorder)
                                    .padding(.horizontal, 10)
                                
                                LazyVGrid(columns: cols, spacing: 2) {
                                    ForEach(pexelsViewModel.images, id: \.id) { image in
                                        if let url = URL(string: image.src.portrait) {
                                            Button {
                                                selectedImageURL = url
                                            } label: {
                                                ZStack {
                                                    Rectangle()
                                                        .fill(Color.gray.opacity(0.15))
                                                        .frame(width: w * 0.22, height: w * 0.22)
                                                        .cornerRadius(10)
                                                    
                                                    AsyncImage(url: url) { phase in
                                                        switch phase {
                                                        case .success(let image):
                                                            image
                                                                .resizable()
                                                                .scaledToFill()
                                                                .frame(width: w * 0.22, height: w * 0.22)
                                                                .cornerRadius(10)
                                                        case .empty:
                                                            ProgressView()
                                                                .frame(width: w * 0.22, height: w * 0.22)
                                                        case .failure:
                                                            Rectangle()
                                                                .fill(.gray)
                                                                .frame(width: w * 0.22, height: w * 0.22)
                                                                .cornerRadius(10)
                                                                .overlay(Image(systemName: "xmark")
                                                                    .foregroundStyle(.white))
                                                        @unknown default:
                                                            EmptyView()
                                                        }
                                                    }
                                                }
                                            }
                                            .buttonStyle(.plain)
                                        } else {
                                            Rectangle()
                                                .fill(Color.gray.opacity(0.3))
                                                .frame(width: w * 0.22, height: w * 0.22)
                                                .cornerRadius(10)
                                        }
                                    }
                                }
                                
                            }
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
                        .padding(.top, h * (20/800))
                    }
                    .task {
                        await pexelsViewModel.loadPics(count: 9)
                    }
                    .onReceive(timer) { now = $0 }
                }
            }
        }
    }
}
#Preview {
    HappyPicturesView()
        .environmentObject(HappysViewModel())
        .environmentObject(WallPicturesViewModel())
}
