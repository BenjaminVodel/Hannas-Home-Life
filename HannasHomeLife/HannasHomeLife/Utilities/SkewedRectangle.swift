//
//  SkewedRectangle.swift
//  TestAbschlussProjekt
//
//  Created by Benjamin Vodel on 27.09.25.
//

import Foundation
import SwiftUI

struct SkewedRectangle: Shape {
    var leftTop: CGFloat
    var rightTop: CGFloat
    var leftBottom: CGFloat
    var rightBottom: CGFloat
    
    func path(in rect: CGRect) -> Path {
        var path = Path()
        // Start links oben
        path.move(to: CGPoint(x: rect.minX, y: rect.minY + leftTop))
        // Rechts oben, aber etwas tiefer → dadurch ist links höher
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY + rightTop))
        // Rechts unten
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY + rightBottom))
        // Links unten
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY + leftBottom))
        path.closeSubpath()
        return path
    }
}
