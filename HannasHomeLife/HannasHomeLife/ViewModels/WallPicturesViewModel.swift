//
//  WallPicturesVM.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 06.10.25.
//

import Foundation
import SwiftUI

class WallPicturesViewModel: ObservableObject {
    
    @AppStorage("smallPicture") var smallPicture: String = ""
    @AppStorage("midPicture") var midPicture: String = ""
    @AppStorage("bigPicture") var bigPicture: String = ""
    
    
    func buyPicture(imageURL: String, category: String) {
        switch category {
        case "small":
            smallPicture = imageURL
        case "mid":
            midPicture = imageURL
        case "big":
            bigPicture = imageURL
        default:
            break
        }
    }
}
