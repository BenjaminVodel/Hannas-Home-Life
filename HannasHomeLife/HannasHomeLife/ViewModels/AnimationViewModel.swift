//
//  AnimationViewModel.swift
//  HannasHomeLife
//
//  Created by Benjamin Vodel on 23.10.25.
//

import Foundation
import SwiftUI

class AnimationViewModel: ObservableObject {
    @Published var eyesOpen: Bool = true
    @Published var mouthOpen: Bool = false
    // MARK: GPT Hilfe
    
    private var eyeTimer: Timer?
    private var mouthTimer: Timer?
    
    func startBlinking() {
        let randomInterval: Double = Double.random(in: 2.5...6.0)
        
        eyeTimer = Timer.scheduledTimer(withTimeInterval: randomInterval, repeats: false) { timer in
            self.eyesOpen = false
            Timer.scheduledTimer(withTimeInterval: 0.2, repeats: false) { timer in
                self.eyesOpen = true
                self.startBlinking()
            }
        }
    }
    
    func stopBlinking() {
        eyeTimer?.invalidate()
        eyeTimer = nil
    }

}
