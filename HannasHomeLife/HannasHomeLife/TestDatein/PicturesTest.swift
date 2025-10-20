//
//  PicturesTest.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 08.10.25.
//

import SwiftUI

struct PicturesTest: View {
    @EnvironmentObject private var happysViewModel: HappysViewModel
    
    @StateObject private var pexelsViewModel = PexelsViewModel()
    @StateObject private var nasaViewModel = NasaViewModel()
    
    @State private var showHomepage = false
    @State private var showCart = false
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
            } else {
                
                ZStack {
                    ShopStatusBarView(dateText: dateString, barColor: .gray)
                        .zIndex(1)
                    ZStack(alignment: .top) {
                        ShopGradientView(width: w * (400/400), height: h * (640/800))
                        
                        
                        VStack(spacing: h * (30/800)) {
                            HStack {
                                ZStack {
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

                                        TextField("Suchbegriff eingeben", text: $pexelsViewModel.searchTerm)
                                            .textFieldStyle(.roundedBorder)
                                            .padding(.horizontal)
                                            
                                        
                                        if let selectedURL = selectedImageURL {
                                            VStack {
                                                
                                                AsyncImage(url: selectedURL) { phase in
                                                    switch phase {
                                                    case .success(let image):
                                                        image
                                                            .resizable()
                                                            .scaledToFill()
                                                            .frame(width: w * 0.6, height: h * 0.4)
                                                            .cornerRadius(15)
                                                            .clipShape(.rect)
                                                    case .empty:
                                                        ProgressView()
                                                            .frame(width: w * 0.6, height: h * 0.4)
                                                    case .failure:
                                                        Rectangle()
                                                            .fill(Color.gray)
                                                            .frame(width: w * 0.6, height: h * 0.4)
                                                            .overlay(Text("Fehler beim Laden"))
                                                    @unknown default:
                                                        EmptyView()
                                                    }
                                                }
                                                
                                                Button("Zurück zu allen Bildern") {
                                                    selectedImageURL = nil
                                                }
                                                .padding(.top, 8)
                                                .font(.system(size: 30))
                                            }
                                        } else {
                                            LazyVGrid(columns: cols, spacing: 10) {
                                                ForEach(pexelsViewModel.images, id: \.id) { image in
                                                    if let url = URL(string: image.src.portrait) {
                                                        Button {
                                                            selectedImageURL = url
                                                        } label: {
                                                            ZStack {
                                                                Rectangle()
                                                                    .fill(Color.gray.opacity(0.15))
                                                                    .frame(width: w * 0.25, height: w * 0.25)
                                                                    .cornerRadius(10)
                                                                
                                                                AsyncImage(url: url) { phase in
                                                                    switch phase {
                                                                    case .success(let image):
                                                                        image
                                                                            .resizable()
                                                                            .scaledToFill()
                                                                            .frame(width: w * 0.25, height: w * 0.25)
                                                                            .cornerRadius(10)
                                                                    case .empty:
                                                                        ProgressView()
                                                                            .frame(width: w * 0.25, height: w * 0.25)
                                                                    case .failure:
                                                                        Rectangle()
                                                                            .fill(.gray)
                                                                            .frame(width: w * 0.25, height: w * 0.25)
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
                                                            .frame(width: w * 0.25, height: w * 0.25)
                                                            .cornerRadius(10)
                                                    }
                                                }
                                            }
                                            Button {
                                                Task {
                                                    await pexelsViewModel.loadPics(count: 9)
                                                }
                                            } label: {
                                                Text("Neu laden")
                                                    .font(.system(size: 25))
                                            }
                                        }
                                       
                                    }
                                }
                            }
                            .frame(width: w * (364/400), height: h * (320/800), alignment: .top)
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
    PicturesTest()
        .environmentObject(HappysViewModel())
}
