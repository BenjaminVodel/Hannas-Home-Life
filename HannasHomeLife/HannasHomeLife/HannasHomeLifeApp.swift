//
//  HannasHomeLifeApp.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 06.10.25.
//

import SwiftUI
import SwiftData

@main
struct HannasHomeLifeApp: App {
    @StateObject private var shopViewModel = ShopViewModel()
    @StateObject private var happysViewModel = HappysViewModel()

    var body: some Scene {
        WindowGroup {
            NavigatorView()
                .environmentObject(shopViewModel)
                .environmentObject(happysViewModel)
                .modelContainer(for: [ShopItemModel.self])
        }
    }
}
