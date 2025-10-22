//
//  ShopHomepage.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 07.10.25.
//

import SwiftUI

struct HomepageView: View {
    @EnvironmentObject private var happysViewModel: HappysViewModel
    
    @State private var showDogs = false
    @State private var showCart = false
    @State private var showClothes = false
    @State private var showDeals = false
    @State private var showPictures = false
    
    @State private var gutscheinCodeInput = ""
    
    @State private var now = Date()
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var dateString: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "HH:mm / dd.MM.yy"
        return formatter.string(from: now)
    }
    
    var body: some View {
        GeometryReader { geometry in
            
            // swiftlint:disable identifier_name 
            
            let w = geometry.size.width
            let h = geometry.size.height
            // swiftlint:enable identifier_name
            if showCart {
                CartView()
            } else if showDogs {
                HappyDogsView()
            } else if showDeals {
                HappyDealsView()
            } else if showPictures {
                PicturesTest()
            } else if showClothes {
                HappyClothesView()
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
                                        
                                        Text("Happy Shop")
                                            .foregroundStyle(.yellow)
                                            .font(.system(size: h * (40/800)))
                                            .padding(.top, h * (40/800))
                                        
                                        
                                        Text("\(happysViewModel.happyPoints) Happys")
                                            .font(.system(size: h * (25/800)))
                                            .padding(.bottom, h * (4/800))
                                        
                                        Button {
                                            showCart = true
                                        } label: {
                                            Image(systemName: "cart.fill")
                                                .foregroundStyle(.black)
                                                .font(.system(size: h * (50/800)))
                                        }
                                    }
                                }
                            }
                            
                            VStack(spacing: h * (40/800)) {
                                HStack(spacing: w * (40/400)) {
                                    Button {
                                        showDeals = true
                                    } label: {
                                        ZStack {
                                            Rectangle()
                                                .frame(width: w * (160/400), height: h * (80/800))
                                                .foregroundStyle(.green)
                                                .border(.black)
                                            Text("Happy Deals")
                                                .foregroundStyle(.black)
                                                .font(.system(size: h * (20/800)))
                                        }
                                    }
                                    Button {
                                        showDogs = true
                                    } label: {
                                        ZStack {
                                            Rectangle()
                                                .frame(width: w * (160/400), height: h * (80/800))
                                                .foregroundStyle(.green)
                                                .border(.black)
                                            Text("Happy Dogs")
                                                .foregroundStyle(.black)
                                                .font(.system(size: h * (20/800)))
                                        }
                                    }
                                }
                                HStack(spacing: w * (40/400)) {
                                    Button {
                                        showClothes = true
                                    } label: {
                                        ZStack {
                                            Rectangle()
                                                .frame(width: w * (160/400), height: h * (80/800))
                                                .foregroundStyle(.green)
                                                .border(.black)
                                            Text("Happy Chlothes")
                                                .foregroundStyle(.black)
                                                .font(.system(size: h * (20/800)))
                                        }
                                    }
                                    Button {
                                        showPictures = true
                                    } label: {
                                        ZStack {
                                            Rectangle()
                                                .frame(width: w * (160/400), height: h * (80/800))
                                                .foregroundStyle(.green)
                                                .border(.black)
                                            Text("Happy Pictures")
                                                .foregroundStyle(.black)
                                                .font(.system(size: h * (20/800)))
                                        }
                                    }
                                }
                                
                                VStack {
                                    ZStack {
                                        if gutscheinCodeInput.isEmpty {
                                            Text("* Gutschein Code *")
                                                .font(.system(size: h * (30/800)))
                                                .border(.black)
                                                .frame(width: w * (300/400), height: h * (20/800))
                                        }
                                        
                                        TextField("", text: $gutscheinCodeInput)
                                            .textFieldStyle(.plain)
                                            .font(.system(size: h * (30/800)))
                                            .frame(width: w * (240/400), height: h * (20/800))
                                    }
                                    
                                    Button("Einlösen") {
                                        if gutscheinCodeInput == "Happy" { happysViewModel.happyPoints += 100 }
                                        gutscheinCodeInput = ""
                                    }
                                    .font(.system(size: h * (34/800)))
                                    .padding(.vertical, h * (40/800))
                                }
                            }
                        }
                        .frame(width: w * (364/400), height: h * (320/800), alignment: .top)
                    }
                    .position(x: w * (200/400), y: h * (320/800))
                }
            }
        }
        .onReceive(timer) { now = $0 }
    }
}

#Preview {
    HomepageView()
        .environmentObject(HappysViewModel())
}
