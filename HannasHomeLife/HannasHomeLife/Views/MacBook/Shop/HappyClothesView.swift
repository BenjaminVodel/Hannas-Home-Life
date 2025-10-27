//
//  HappyClothes.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 07.10.25.
//

import SwiftUI
import SwiftData

struct HappyClothesView: View {
    @Environment(\.modelContext) private var context
    @Query private var shopItems: [ShopItemModel]
    
    @EnvironmentObject private var happysViewModel: HappysViewModel
    
    @State private var showHomepage = false
    @State private var showCart = false
    
    
    
    @State private var now = Date()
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
                        
                        
                        VStack(spacing: h * (30/800)) {
                            ZStack {
                                VStack {
                                    Button {
                                        showHomepage = true
                                    } label: {
                                        Text("Happy Shop")
                                            .foregroundStyle(.yellow)
                                            .font(.system(size: h * (40/800)))
                                            .padding(.top, h * (40/800))
                                    }
                                    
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
                                    
                                    ScrollView {
                                        VStack {
                                            
                                            Text("Je Beanie \(ClothesItemCategory.beanie.rawValue) Happys")
                                                .font(.largeTitle)
                                            
                                            HStack {
                                                ForEach(shopItems.filter { $0.category == .beanie }) { item in
                                                    Button {
                                                        item.isInCart.toggle()
                                                        try? context.save()
                                                    } label: {
                                                        Image(item.previewImage)
                                                            .resizable()
                                                            .scaledToFill()
                                                            .overlay(
                                                                RoundedRectangle(cornerRadius: 30)
                                                                    .stroke(
                                                                        item.isInCart ? .green : .black,
                                                                        lineWidth: 3
                                                                    )
                                                            )
                                                    }
                                                    .buttonStyle(.plain)
                                                    .disabled(item.isBought)
                                                }
                                            }.padding(4)
                                            
                                            Text("Je Haare \(ClothesItemCategory.hair.rawValue) Happys")
                                                .font(.largeTitle)
                                            HStack {
                                                ForEach(shopItems.filter { $0.category == .hair }) { item in
                                                    Button {
                                                        item.isInCart.toggle()
                                                        try? context.save()
                                                    } label: {
                                                        Image(item.previewImage)
                                                            .resizable()
                                                            .scaledToFill()
                                                            .overlay(
                                                                RoundedRectangle(cornerRadius: 40)
                                                                    .stroke(
                                                                        item.isInCart ? .green : .black,
                                                                        lineWidth: 3
                                                                    )
                                                            )
                                                    }
                                                    .buttonStyle(.plain)
                                                    .disabled(item.isBought)
                                                }
                                            }.padding(4)
                                            
                                            Text("Je Glasses \(ClothesItemCategory.glasses.rawValue) Happys")
                                                .font(.largeTitle)
                                            
                                            HStack {
                                                ForEach(shopItems.filter { $0.category == .glasses }) { item in
                                                    Button {
                                                        item.isInCart.toggle()
                                                        try? context.save()
                                                    } label: {
                                                        Image(item.previewImage)
                                                            .resizable()
                                                            .scaledToFill()
                                                            .overlay(
                                                                RoundedRectangle(cornerRadius: 30)
                                                                    .stroke(
                                                                        item.isInCart ? .green : .black,
                                                                        lineWidth: 3
                                                                    )
                                                            )
                                                    }
                                                    .buttonStyle(.plain)
                                                    .disabled(item.isBought)
                                                }
                                            }.padding(4)
                                            
                                            Text("Je Necklace \(ClothesItemCategory.necklace.rawValue) Happys")
                                                .font(.largeTitle)
                                            
                                            HStack {
                                                ForEach(shopItems.filter { $0.category == .necklace }) { item in
                                                    Button {
                                                        item.isInCart.toggle()
                                                        try? context.save()
                                                    } label: {
                                                        Image(item.previewImage)
                                                            .resizable()
                                                            .scaledToFill()
                                                            .overlay(
                                                                RoundedRectangle(cornerRadius: 30)
                                                                    .stroke(
                                                                        item.isInCart ? .green : .black,
                                                                        lineWidth: 3
                                                                    )
                                                            )
                                                    }
                                                    .disabled(item.isBought)
                                                    .buttonStyle(.plain)
                                                }
                                            }.padding(4)
                                            
                                            Text("Je Body \(ClothesItemCategory.body.rawValue) Happys")
                                                .font(.largeTitle)
                                            
                                            
                                            HStack {
                                                ForEach(shopItems.filter { $0.category == .body }) { item in
                                                    Button {
                                                        item.isInCart.toggle()
                                                        try? context.save()
                                                    } label: {
                                                        Image(item.previewImage)
                                                            .resizable()
                                                            .scaledToFill()
                                                            .overlay(
                                                                RoundedRectangle(cornerRadius: 30)
                                                                    .stroke(
                                                                        item.isInCart ? .green : .black,
                                                                        lineWidth: 3
                                                                    )
                                                            )
                                                    }
                                                    .buttonStyle(.plain)
                                                    .disabled(item.isBought)
                                                }
                                            }.padding(4)
                                        }
                                        
                                        
                                    }
                                    
                                    
                                    
                                }
                                
                                
                            }
                            
                            
                        }
                        .frame(width: w * (376/400), height: h * (620/800), alignment: .top)
                    }
                    .position(x: w * (200/400), y: h * (320/800))
                }
            }
        }
    }
}


#Preview {
    HappyClothesView()
        .environmentObject(HappysViewModel())
        .environmentObject(ShopViewModel())
        .modelContainer(for: ShopItemModel.self, inMemory: true)
}
