//
//  FrageModel.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 08.11.25.
//

import Foundation

struct QuestionModel: Identifiable, Hashable {
    let id = UUID()
    let question: String
    let answers: [String]
    let correctAnswer: Int
}
