//
//  PicturesViewModel.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 10.11.25.
//

import Foundation
import SwiftUI

class PicturesViewModel: ObservableObject {
    @AppStorage("Background") var background: String = ""
    
    @Published var images = [
        "chloe1",
        "chloe2",
        "chloe3",
        "chloe4",
        "chloe5",
        "chloe6",
        "chloe7",
        "chloe8",
        "chloe9",
        "chloe10",
        "chloe11",
        "chloe12",
        "chloe13",
        "chloe14",
        "chloe15",
        "chloe16",
        "chloe17",
        "chloe18",
        "chloe19",
        "chloe20",
        "chloe21"
    ]
}
