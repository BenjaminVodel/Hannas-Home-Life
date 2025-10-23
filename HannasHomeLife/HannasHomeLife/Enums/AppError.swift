//
//  HTTPError.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 08.10.25.
//

import Foundation

enum AppError: String, Error {
    case invalidURL = "Ungültige URL."
    case fetchFailed = "Daten laden fehlgeschlagen."
    case modelCreationFailed = "ModelContainer konnte nicht erstellt werden."
}
