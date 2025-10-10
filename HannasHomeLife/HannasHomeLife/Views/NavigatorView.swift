//
//  NavigatorView.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import SwiftUI

struct NavigatorView: View {
    // GPT KI generiert
    init() {
        let appearance = UITabBarAppearance()
        appearance.configureWithOpaqueBackground()
        
        // Hintergrundfarbe
        appearance.backgroundColor = UIColor.black
        
        // Inaktiv
        appearance.stackedLayoutAppearance.normal.iconColor = .lightGray
        appearance.stackedLayoutAppearance.normal.titleTextAttributes = [.foregroundColor: UIColor.lightGray]
        
        // Aktiv
        appearance.stackedLayoutAppearance.selected.iconColor = .red
        appearance.stackedLayoutAppearance.selected.titleTextAttributes = [.foregroundColor: UIColor.red]
        
        UITabBar.appearance().standardAppearance = appearance
        UITabBar.appearance().scrollEdgeAppearance = appearance
    }
    
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            ZStack {
                TabView {
                    Tab("Schlafzimmer", systemImage: "house.fill") {
                        SchlafzimmerView()
                    }
                    Tab("Wohnzimmer", systemImage: "house.fill") {
                        WohnzimmerView()
                    }
                }
            }
            .frame(width: 400, height: 800)
        }
    }
}

#Preview {
    NavigatorView()
}
