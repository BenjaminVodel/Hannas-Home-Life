//
//  ShopGradientView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 09.10.25.
//

import SwiftUI

struct ShopGradientView: View {
    var width: CGFloat
    var height: CGFloat
    var colors: [Color] = [.red, .orange, .yellow]
    var borderColor: Color = .green

    var body: some View {
        Rectangle()
            .fill(LinearGradient(colors: colors, startPoint: .top, endPoint: .bottom))
            .frame(width: width, height: height)
            .overlay(
                Rectangle().stroke(borderColor, lineWidth: height * (8/800))
            )
    }
}
