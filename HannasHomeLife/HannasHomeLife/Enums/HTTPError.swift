//
//  HTTPError.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 08.10.25.
//

import Foundation

enum HTTPError: String, Error {
    case invalidURL = "Ungültige URL."
    case fetchFailed = "Daten laden fehlgeschlagen."
}
