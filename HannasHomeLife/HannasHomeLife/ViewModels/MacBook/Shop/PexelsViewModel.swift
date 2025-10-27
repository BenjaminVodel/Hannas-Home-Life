//
//  PexelsViewModel.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 20.10.25.
//

import Foundation

@MainActor
class PexelsViewModel: ObservableObject {
    @Published var images: [PexelsImageModel] = []
    @Published var searchTerm: String = ""
    @Published var errorMessage: String?

    private let repository = PexelsRepository()
    
    func loadPics(count: Int = 9) async {
        errorMessage = nil
        do {
            let fetched = try await repository.fetchPexelsPictures(searchTerm: searchTerm, count: count)
            images = fetched
           
        } catch {
            errorMessage = "Fehler beim Laden der Bildern."
            print("Fehler beim Laden der Bilder: \(error.localizedDescription)")
        }
    }
}
