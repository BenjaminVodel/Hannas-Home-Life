//
//  TeleskopView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI

struct TeleskopView: View {
    @StateObject private var teleskopViewModel = TeleskopViewModel()
    @State var emptyImage = "empty"
    private var isEmpty = false
    
    

    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            let size = min(w, h)
            
            let rimOuter = size * 1.7
            let rimInner = size * 1.35
            let rimWidth = rimOuter - rimInner
            let contentOffsetX = w * -0.34

            ZStack {
                Color.black.ignoresSafeArea()
// MARK: GPT generiertes Okular-Design + Hilfsfunktionen
                VStack(spacing: h * -0.1) {
                    

                    ZStack {
                        Image(isEmpty ? emptyImage : teleskopViewModel.images[teleskopViewModel.currentIndex])
                            .resizable()
                            .scaledToFill()
                            .frame(width: rimInner, height: rimInner)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .strokeBorder(Color.white.opacity(0.28), lineWidth: size * 0.008)
                            )
                            .shadow(color: .black.opacity(0.9), radius: size * 0.15)

                        Circle()
                            .strokeBorder(
                                LinearGradient(
                                    colors: [
                                        .white.opacity(0.05),
                                        .gray.opacity(0.6),
                                        .white.opacity(0.01)
                                    ],
                                    startPoint: .top,
                                    endPoint: .bottom
                                ),
                                lineWidth: rimWidth
                            )
                            .frame(width: rimOuter, height: rimOuter)
                            .blur(radius: size * 0.09)
                            .overlay(
                                Circle()
                                    .strokeBorder(
                                        RadialGradient(
                                            colors: [.black.opacity(0.7), .clear],
                                            center: .center,
                                            startRadius: rimInner * 0.45,
                                            endRadius: rimInner * 0.55
                                        ),
                                        lineWidth: rimWidth * 0.7
                                    )
                                    .frame(width: rimOuter, height: rimOuter)
                            )
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .offset(x: contentOffsetX)

                    HStack(spacing: w * 0.25) {
                        Button(action: teleskopViewModel.lastImage) {
                            Image(systemName: "chevron.left.circle.fill")
                                .font(.system(size: size * 0.12, weight: .bold))
                        }

                        Button(action: teleskopViewModel.nextImage) {
                            Image(systemName: "chevron.right.circle.fill")
                                .font(.system(size: size * 0.12, weight: .bold))
                        }
                    }
                    .frame(maxWidth: .infinity, alignment: .center)
                    .foregroundStyle(.white.opacity(0.95))
                    .shadow(radius: size * 0.03)
                    .padding(.bottom, h * 0.05)
                    .offset(x: contentOffsetX)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
}

#Preview {
    TeleskopView()
}
