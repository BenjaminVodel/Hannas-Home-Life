//
//  PexelsRepository.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 20.10.25.
//

import Foundation

struct PexelsRepository {
    func fetchPexelsPictures(searchTerm: String, count: Int = 9) async throws -> [PexelsImageModel] {
        var allImages: [PexelsImageModel] = []
        let randomPage = Int.random(in: 1...10)
        
        let urlString = "https://api.pexels.com/v1/search?query=\(searchTerm)&orientation=portrait&per_page=\(count)&page=\(randomPage)&locale=de-DE"
        
        guard let url = URL(string: urlString) else {
            print("Ungültige URL: \(urlString)")
            throw AppError.invalidURL
        }

        var request = URLRequest(url: url)
        request.setValue(ApiKey.pexelsKey.rawValue, forHTTPHeaderField: "Authorization")
        
        do {
            let (data, response) = try await URLSession.shared.data(for: request)
            
            if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
                print("Serverfehler: \(http.statusCode)")
                throw AppError.fetchFailed
            }
            
            let decoded = try JSONDecoder().decode(PexelsSearchResponse.self, from: data)
            allImages = decoded.photos
            
        } catch {
            print("Fehler beim Laden oder Dekodieren: \(error.localizedDescription)")
            throw AppError.fetchFailed
           
        }
        
        return allImages
    }
}
