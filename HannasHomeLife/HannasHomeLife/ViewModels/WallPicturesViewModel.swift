//
//  WallPicturesVM.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 06.10.25.
//

import Foundation

@MainActor

class WallPicturesViewModel: ObservableObject {
    
    @Published var picture: String = ""
    @Published var bigPictures: [WallPicturesModel] = []
    @Published var midPictures: [WallPicturesModel] = []
    @Published var smallPictures: [WallPicturesModel] = []
    
    
}
