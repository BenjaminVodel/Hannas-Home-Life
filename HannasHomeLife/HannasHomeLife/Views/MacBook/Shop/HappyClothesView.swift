//
//  HappyClothes.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 07.10.25.
//

import SwiftUI

struct HappyClothesView: View {
    @EnvironmentObject private var happysViewModel: HappysViewModel
    
    @State private var showHomepage = false
    @State private var showCart = false
    
    @State var isSelected = false
    @State private var selectedItems: Set<String> = []
    
    let bodyOption = [ "body2P", "body3P", "body4P"]
    let hairOption = [ "hair2P", "hair3P", "hair4P"]
    let glassesOption = [ "glasses1P", "glasses2P", "glasses3P", "glasses4P"]
    let necklaceOption = [ "necklace1P", "necklace2P", "necklace3P", "necklace4P"]
    let hatOption = [ "beanie1P", "beanie2P", "beanie3P", "beanie4P"]
    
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
                                        
                                        Button {
                                            showCart = true
                                        } label: {
                                            Image(systemName: "cart.fill")
                                                .foregroundStyle(.black)
                                                .font(.system(size: h * (50/800)))
                                        }
                                        
                                       
                                    
                                            ScrollView {
                                                
                                                Text("Beanies")
                                                    .font(.largeTitle)
                                                
                                                HStack {
                                                    ForEach(hatOption, id: \.self) { beanie in
                                                        Button {
                                                            if selectedItems.contains(beanie) {
                                                                selectedItems.remove(beanie)
                                                            } else {
                                                                selectedItems.insert(beanie)
                                                            }
                                                        } label: {
                                                            Image(beanie)
                                                                .resizable()
                                                                .scaledToFill()
                                                                .overlay(
                                                                    RoundedRectangle(cornerRadius: 30)
                                                                        .stroke( selectedItems.contains(beanie) ? .green : .black, lineWidth: 3)
                                                                )
                                                        }
                                                    }
                                                }
                                                
                                                Text("Hairs")
                                                    .font(.largeTitle)
                                                
                                                HStack {
                                                    ForEach(hairOption, id: \.self) { hair in
                                                        Button {
                                                            if selectedItems.contains(hair) {
                                                                selectedItems.remove(hair)
                                                            } else {
                                                                selectedItems.insert(hair)
                                                            }
                                                        } label: {
                                                            Image(hair)
                                                                .resizable()
                                                                .scaledToFill()
                                                                .overlay(
                                                                    RoundedRectangle(cornerRadius: 40)
                                                                        .stroke( selectedItems.contains(hair) ? .green : .black, lineWidth: 3)
                                                                )
                                                        }
                                                    }
                                                }
                                                
                                                Text("Glasses")
                                                    .font(.largeTitle)
                                                
                                                HStack {
                                                    ForEach(glassesOption, id: \.self) { glasses in
                                                        Button {
                                                            if selectedItems.contains(glasses) {
                                                                selectedItems.remove(glasses)
                                                            } else {
                                                                selectedItems.insert(glasses)
                                                            }
                                                        } label: {
                                                            Image(glasses)
                                                                .resizable()
                                                                .scaledToFill()
                                                                .overlay(
                                                                    RoundedRectangle(cornerRadius: 30)
                                                                        .stroke( selectedItems.contains(glasses) ? .green : .black, lineWidth: 3)
                                                                )
                                                        }
                                                    }
                                                }
                                                
                                                Text("Necklaces")
                                                    .font(.largeTitle)
                                                
                                                HStack {
                                                    ForEach(necklaceOption, id: \.self) { necklace in
                                                        Button {
                                                            if selectedItems.contains(necklace) {
                                                                selectedItems.remove(necklace)
                                                            } else {
                                                                selectedItems.insert(necklace)
                                                            }
                                                        } label: {
                                                            Image(necklace)
                                                                .resizable()
                                                                .scaledToFill()
                                                                .overlay(
                                                                    RoundedRectangle(cornerRadius: 30)
                                                                        .stroke(selectedItems.contains(necklace) ? .green : .black, lineWidth: 3)
                                                                )
                                                        }
                                                    }
                                                }
                                                
                                                Text("Outfits")
                                                    .font(.largeTitle)
                                                
                                                HStack {
                                                    ForEach(bodyOption, id: \.self) { body in
                                                        Button {
                                                            if selectedItems.contains(body) {
                                                                selectedItems.remove(body)
                                                            } else {
                                                                selectedItems.insert(body)
                                                            }
                                                        } label: {
                                                            Image(body)
                                                                .resizable()
                                                                .scaledToFill()
                                                                .overlay(
                                                                    RoundedRectangle(cornerRadius: 30)
                                                                        .stroke( selectedItems.contains(body) ? .green : .black, lineWidth: 3)
                                                                )
                                                        }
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
        HappyClothesView()
            .environmentObject(HappysViewModel())
    }
