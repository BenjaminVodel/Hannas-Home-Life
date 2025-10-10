//
//  NasaRepository.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 08.10.25.
//

import Foundation

struct NasaRepository {
    func fetchAstronomyPictures(count: Int) async throws -> [NasaImageModel] {
        let urlString = "https://api.nasa.gov/planetary/apod?api_key=\(ApiKey.nasaKey.rawValue)&count=\(count)"
        guard let url = URL(string: urlString) else {
            throw HTTPError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        if let http = response as? HTTPURLResponse, !(200...299).contains(http.statusCode) {
            throw HTTPError.fetchFailed
        }

        do {
            let decoded = try JSONDecoder().decode([NasaImageModel].self, from: data)
            // Nur Bild-URLs behalten, keine Videos
            return decoded.filter { $0.url.hasSuffix(".jpg") || $0.url.hasSuffix(".png") }
        } catch {
            throw HTTPError.fetchFailed
        }
    }
}
