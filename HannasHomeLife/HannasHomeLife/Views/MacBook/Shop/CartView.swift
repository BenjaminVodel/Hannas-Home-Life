//
//  CartView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 07.10.25.
//


import SwiftUI
import SwiftData

struct CartView: View {
    @Environment(\.modelContext) private var context
    @Query(filter: #Predicate<ShopItemModel> { $0.isInCart })
    private var cartItems: [ShopItemModel]
    
    @EnvironmentObject private var happysViewModel: HappysViewModel
    
    
    @State private var showHomepage = false
    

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
                                        
                                        
                                            Image(systemName: "cart.fill")
                                                .foregroundStyle(.black)
                                                .font(.system(size: h * (50/800)))
                                        
                                        Text("Gesamtkosten: \(happysViewModel.totalPrice(for: cartItems)) Happys")
                                            .font(.system(size: h * (25/800)))
                                        
                                       
                                        Button("Jetzt kaufen") {
                                            happysViewModel.happyPoints -= happysViewModel.totalPrice(for: cartItems)
                                            
                                            for item in cartItems {
                                                item.isBought = true
                                                item.isInCart = false
                                            }
                                            try? context.save()
                                            
                                        }
                                        .disabled(happysViewModel.totalPrice(for: cartItems) > happysViewModel.happyPoints || cartItems.isEmpty)
                                        
                                        
                                        .font(.system(size: h * (25/800)))
                                    
                                            ScrollView {
                                                VStack {
                                                    ForEach(cartItems) { item in
                                                        Image(item.previewImage)
                                                            .resizable()
                                                            .scaledToFill()
                                                    }
                                                }
                                                
                                        }
                                        
                                        
                                        
                                    }
                                    
                                 
                                }
                            
                            
                        }
                        .frame(width: w * (364/400), height: h * (620/800), alignment: .top)
                    }
                    .position(x: w * (200/400), y: h * (320/800))
                }
            }
        }
    }
}
    
    
    #Preview {
        CartView()
            .environmentObject(HappysViewModel())
            .modelContainer(for: ShopItemModel.self, inMemory: true)
    }
