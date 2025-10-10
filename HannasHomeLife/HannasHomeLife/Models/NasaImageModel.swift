//
//  NasaImage.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 08.10.25.
//

import Foundation

struct NasaImageModel: Identifiable, Codable {
    let id = UUID()
    let url: String
    let copyright: String?
}
