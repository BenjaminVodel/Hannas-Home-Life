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
    // GPT generiert
    
    private var eyeTimer: Timer?
    private var mouthTimer: Timer?
    
    func startBlinking() {
        let randomInterval: Double = Double.random(in: 2.5...6.0)
        
        eyeTimer = Timer.scheduledTimer(withTimeInterval: randomInterval, repeats: false) { _ in
            self.eyesOpen = false
            Timer.scheduledTimer(withTimeInterval: 0.2, repeats: false) { _ in
                self.eyesOpen = true
                self.startBlinking()
            }
        }
    }
    
    func stopBlinking() {
        eyeTimer?.invalidate()
        eyeTimer = nil
    }
    
    func startTalking() {
        let randomInterval = Double.random(in: 0.4...1.0)
        
        mouthTimer = Timer.scheduledTimer(withTimeInterval: randomInterval, repeats: false) { _ in
            self.mouthOpen = true
            
            let speakingDuration = Double.random(in: 0.2...0.4)
            Timer.scheduledTimer(withTimeInterval: speakingDuration, repeats: false) { _ in
                self.mouthOpen = false
                self.startTalking()
            }
        }
    }
    
    func stopTalking() {
        mouthTimer?.invalidate()
        mouthTimer = nil
        mouthOpen = false
    }
}
