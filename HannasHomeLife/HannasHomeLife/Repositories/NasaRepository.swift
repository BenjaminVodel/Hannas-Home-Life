//
//  NasaRepository.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 08.10.25.
//

import Foundation

struct NasaRepository {
    func fetchAstronomyPictures(count: Int) async throws -> [NasaImageModel] {
        var allImages: [NasaImageModel] = []
        
        
        do {
            while allImages.count < count {
                let remaining = count - allImages.count
                let urlString = "https://api.nasa.gov/planetary/apod?api_key=\(ApiKey.nasaKey.rawValue)&count=\(remaining)&thumbs=True"
                
                guard let url = URL(string: urlString) else {
                    print("Ungültige URL: \(urlString)")
                    throw AppError.invalidURL
                }
                
                
                let (data, response) = try await URLSession.shared.data(from: url)
                
                if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
                    print("Serverfehler: \(http.statusCode)")
                    throw AppError.fetchFailed
                }
                
                let decoded = try JSONDecoder().decode([NasaImageModel].self, from: data)
                
                decoded.forEach {
                    print()
                    print($0.url)
                }
                
                let validImages = decoded.filter { $0.url.hasSuffix(".jpg") || $0.url.hasSuffix(".png") }
                allImages.append(contentsOf: validImages)
            }
        } catch {
            print("Fehler beim Laden oder Dekodieren:", error.localizedDescription)
            throw AppError.fetchFailed
        }
        
        return Array(allImages.prefix(count))
        
    }
}

