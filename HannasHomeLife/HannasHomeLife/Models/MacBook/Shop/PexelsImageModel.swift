//
//  PexelsImageModel.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 20.10.25.
//

import Foundation

struct PexelsImageModel: Identifiable, Codable {
    let id: Int
    let url: String
    let photographer: String
    let alt: String
    let src: PexelsImageSource
}

struct PexelsImageSource: Codable {
    let portrait: String
}
struct PexelsSearchResponse: Codable {
    let photos: [PexelsImageModel]
}
