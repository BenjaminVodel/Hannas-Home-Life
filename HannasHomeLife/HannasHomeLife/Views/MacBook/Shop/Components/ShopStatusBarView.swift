//
//  ShopStatusBarView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 09.10.25.
//

import SwiftUI

struct ShopStatusBarView: View {
    let dateText: String
    var barColor: Color = .gray
    
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            
            ZStack {
                Rectangle()
                    .foregroundStyle(barColor)
                    .frame(width: w * (394/400), height: h * (40/800))
                    .position(x: w * (200/400), y: h * (20/800))
                
                Image(systemName: "wifi")
                    .position(x: w * (30/400), y: h * (20/800))
                    .font(.system(size: h * (24/800)))
                
                Image(systemName: "speaker.wave.3.fill")
                    .position(x: w * (70/400), y: h * (20/800))
                    .font(.system(size: h * (24/800)))
                
                Image(systemName: "battery.50")
                    .position(x: w * (110/400), y: h * (20/800))
                    .font(.system(size: h * (24/800)))
                
                Image(systemName: "network")
                    .position(x: w * (150/400), y: h * (20/800))
                    .font(.system(size: h * (24/800)))
                
                Image(systemName: "magnifyingglass")
                    .position(x: w * (190/400), y: h * (20/800))
                    .font(.system(size: h * (24/800)))
                
                Text(dateText)
                    .position(x: w * (300/400), y: h * (20/800))
                    .font(.system(size: h * (24/800)))
            }
            .frame(width: w, height: h, alignment: .topLeading)
        }
    }
}
