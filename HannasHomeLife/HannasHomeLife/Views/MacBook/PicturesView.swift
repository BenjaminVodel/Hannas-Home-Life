//
//  PicturesView.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 10.11.25.
//

import Foundation
import SwiftUI

struct PicturesView: View {
    
    @EnvironmentObject var picturesViewModel: PicturesViewModel
    
    @State private var now = Date()
    @State private var selectedImage: String?
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm / dd.MM.yy"
        return formatter.string(from: now)
    }
    let columns = [
        GridItem(.flexible()),
        GridItem(.flexible()),
        GridItem(.flexible())
    ]
    
    var body: some View {
        NavigationStack {
            VStack {
                ZStack {
                    Color.black.ignoresSafeArea()
                    
                    
                    ZStack {
                        Image("macBook")
                            .resizable()
                        
                        ScrollView {
                            LazyVGrid(columns: columns, spacing: 3) {
                                ForEach(picturesViewModel.images, id: \.self) { imageName in
                                    Button {
                                        selectedImage = imageName
                                    } label: {
                                        Image(imageName)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 80, height: 120)
                                            .cornerRadius(10)
                                    }
                                }
                            }
                        }
                        .frame(width: 360, height: 290)
                        .clipped()
                        .position(x: 200, y: 410)
                        
                        if let selected = selectedImage {
                            ZStack {
                                Color.black.opacity(0.7).ignoresSafeArea()
                                Image(selected)
                                    .resizable()
                                    .scaledToFit()
                                    .frame(maxWidth: 310, maxHeight: 310)
                                    .onTapGesture {
                                        selectedImage = nil
                                    }
                                Button("Auswählen") {
                                    if let selected = selectedImage {
                                        picturesViewModel.background = selected
                                        selectedImage = nil
                                    }
                                }
                                .position(x: 200, y: 570)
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
        .onReceive(timer) { now = $0 }
    }
}
#Preview {
    PicturesView()
        .environmentObject(PicturesViewModel())
}
