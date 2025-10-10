//
//  HappyPictures.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 07.10.25.
//

import SwiftUI

struct HappyPicturesView: View {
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
                                        
                                        Text("Pictures")
                                            .font(.largeTitle)
                                    }
                                }
                            }
                        }
                        .frame(width: w * (364/400), height: h * (320/800), alignment: .top)
                    }
                    .position(x: w * (200/400), y: h * (320/800))
                }
            }
        }
    }
}
    
    
    #Preview {
        HappyPicturesView()
            .environmentObject(HappysViewModel())
    }
