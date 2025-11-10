//
//  TeleskopViewModel.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 10.10.25.
//

import Foundation

@MainActor

class TelescopeViewModel: ObservableObject {
    
    @Published var currentIndex: Int = 0
    @Published var images = ["nasaImage1", "nasaImage2", "nasaImage3", "starChloe", "nasaImage4", "nasaImage5", "nasaImage6", "nasaImage7", "nasaImage8", "nasaImage9", "nasaImage10"]
    
    func nextImage() {
        currentIndex = (currentIndex + 1) % images.count
    }
    
    func lastImage() {
        currentIndex = (currentIndex - 1 + images.count) % images.count
    }
}
