//
//  NasaViewModel.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 08.10.25.
//

import Foundation

@MainActor

class NasaViewModel: ObservableObject {
    @Published var images: [NasaImageModel] = []
    @Published var currentIndex: Int = 0
    @Published var errorMessage: String?

    private let repository = NasaRepository()
    

    
    func loadPics(count: Int = 9) async {
        do {
            let fetched = try await repository.fetchAstronomyPictures(count: count)
            images = fetched
            currentIndex = 0
            errorMessage = nil
        } catch {
            print("Fehler beim Laden der Bilder: \(error.localizedDescription)")
            errorMessage = "Fehler beim Laden der Bilder."
        }
    }
   

    func nextImage() {
        guard !images.isEmpty else { return }
        currentIndex = (currentIndex + 1) % images.count
    }

    func prevImage() {
        guard !images.isEmpty else { return }
        currentIndex = (currentIndex - 1 + images.count) % images.count
    }
    
    

    var currentImageURL: URL? {
        guard images.indices.contains(currentIndex) else { return nil }
        return URL(string: images[currentIndex].url)
    }

    var currentCopyright: String? {
        guard images.indices.contains(currentIndex) else { return nil }
        return images[currentIndex].copyright
    }
}
