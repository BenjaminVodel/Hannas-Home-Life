//
//  ShopView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 05.10.25.
//

import SwiftUI

struct ShopView: View {
    @StateObject private var happysViewModel = HappysViewModel()
    
    @State private var isFullScreen = false
    @State var showAlert: Bool = false
    
    @State private var now = Date()
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm / dd.MM.yy"
        return formatter.string(from: now)
    }
    
    var body: some View {
        NavigationStack {
            GeometryReader { geometry in
                ZStack {
                    Color.black.ignoresSafeArea()
                    
                    Image("macBook")
                        .resizable()
                        .frame(width: geometry.size.width, height: geometry.size.height)
                        .overlay(alignment: .topLeading) {
                            GeometryReader { geometry in
                                let w = geometry.size.width
                                let h = geometry.size.height
                                
                                Button {
                                    isFullScreen.toggle()
                                } label: {
                                    Image(systemName: isFullScreen ?
                                          "arrow.down.right.and.arrow.up.left" :
                                            "arrow.up.left.and.arrow.down.right")
                                        .resizable()
                                        .frame(width: w * (100/400), height: h * (40/800))
                                        .scaleEffect(x: 2.0, y: 1.0)
                                }
                                .position(x: w * (205/400), y: h * (680/800))
                                
                                if isFullScreen == true {
                                    
                                    HomepageView()
                                        .environmentObject(happysViewModel)
                                        .frame(width: w, height: h)
                                } else {
                                    
                                    ZStack(alignment: .top) {
                                        ShopGradientView(width: w * (360/400), height: h * (310/800))
                                        
                                        
                                        
                                        VStack {
                                            
                                            VStack {
                                                Button {
                                                    isFullScreen = true
                                                } label: {
                                                    Text("Happy Shop")
                                                        .foregroundStyle(.yellow)
                                                        .font(.system(size: 26))
                                                        .padding(.top, 6)
                                                }
                                                Text("\(happysViewModel.happyPoints) Happys")
                                                
                                                Button {
                                                    isFullScreen = true
                                                } label: {
                                                    Image(systemName: "cart.fill")
                                                        .foregroundStyle(.black)
                                                        .font(.system(size: 25))
                                                        .padding(.bottom, 30)
                                                }
                                            }
                                           
                                            
                                                
                                            VStack(spacing: 20) {
                                                HStack(spacing: 40) {
                                                    ZStack {
                                                        Button { isFullScreen = true } label: {
                                                            Rectangle()
                                                                .frame(width: 120, height: 50)
                                                                .foregroundStyle(.green)
                                                                .border(.black)
                                                        }
                                                        Text("Happy Deals")
                                                            .foregroundStyle(.black)
                                                            .font(.system(size: 15))
                                                    }
                                                    ZStack {
                                                        Button { isFullScreen = true } label: {
                                                            Rectangle()
                                                                .frame(width: 120, height: 50)
                                                                .foregroundStyle(.green)
                                                                .border(.black)
                                                        }
                                                        Text("Happy Dogs")
                                                            .foregroundStyle(.black)
                                                            .font(.system(size: 15))
                                                    }
                                                }
                                                HStack(spacing: 40) {
                                                    ZStack {
                                                        Button { isFullScreen = true } label: {
                                                            Rectangle()
                                                                .frame(width: 120, height: 50)
                                                                .foregroundStyle(.green)
                                                                .border(.black)
                                                        }
                                                        Text("Happy Clothes")
                                                            .foregroundStyle(.black)
                                                            .font(.system(size: 15))
                                                    }
                                                    ZStack {
                                                        Button { isFullScreen = true } label: {
                                                            Rectangle()
                                                                .frame(width: 120, height: 50)
                                                                .foregroundStyle(.green)
                                                                .border(.black)
                                                        }
                                                        Text("Happy Pictures")
                                                            .foregroundStyle(.black)
                                                            .font(.system(size: 15))
                                                    }
                                                }
                                            }
                                        }
                                        .padding(.top, 10)
                                        .frame(width: w * (364/400), height: h * (320/800), alignment: .top)
                                    }
                                    .position(x: w * (200/400), y: h * (410/800))
                                    
                                    
                                    Rectangle()
                                        .foregroundStyle(.gray)
                                        .frame(width: w * (358/400), height: h * (16/800))
                                        .position(x: w * (200/400), y: h * (260/800))
                                    
                                    Image(systemName: "wifi")
                                        .position(x: w * (40/400), y: h * (258/800))
                                    Image(systemName: "speaker.wave.3.fill")
                                        .position(x: w * (80/400), y: h * (258/800))
                                    Image(systemName: "battery.50")
                                        .position(x: w * (120/400), y: h * (258/800))
                                    Image(systemName: "network")
                                        .position(x: w * (160/400), y: h * (258/800))
                                    Image(systemName: "magnifyingglass")
                                        .position(x: w * (200/400), y: h * (258/800))
                                    
                                    
                                    Text(dateString)
                                        .position(x: w * (320/400), y: h * (258/800))
                                    
                                    
                                    
                                }
                            }
                        }
                        .frame(width: geometry.size.width, height: geometry.size.height)
                }
            }
        }
        .onReceive(timer) { now = $0 }
    }
}

#Preview {
    ShopView()
}
