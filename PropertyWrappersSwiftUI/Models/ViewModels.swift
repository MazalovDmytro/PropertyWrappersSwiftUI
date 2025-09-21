//
//  ViewModels.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import Foundation
import Combine

final class PlayerViewModel: ObservableObject {
    @Published var isPlaying: Bool = false
    @Published var trackTitle: String = "Track A"
    
    func playPause() { isPlaying.toggle() }
    func next() {
        let letters = "ABCDEFGHIJKLMNOPQRSTUVWXYZ"
        let randomChar = letters.randomElement() ?? "B"
        trackTitle = "Track " + String(randomChar)
    }
}

final class CounterViewModel: ObservableObject {
    @Published private(set) var count = 0
    func increment() { count += 1 }
    func decrement() { count -= 1 }
}
