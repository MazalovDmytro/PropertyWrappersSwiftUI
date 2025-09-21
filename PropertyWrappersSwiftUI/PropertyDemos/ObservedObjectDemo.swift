//
//  ObservedObjectDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct ObservedObjectDemo: View {
    @ObservedObject var vm: PlayerViewModel
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Now playing: \(vm.trackTitle)")
            Text(vm.isPlaying ? "▶️ Playing" : "⏸ Paused")
            HStack {
                Button("Play/Pause") { vm.playPause() }
                    .padding(.horizontal, 20)
                    .frame(height: 56)
                    .glassEffect()
                Button("Next") { vm.next() }
                    .padding(.horizontal, 20)
                    .frame(height: 56)
                    .glassEffect()
            }
        }
        .padding()
        .navigationTitle("@ObservedObject")
    }
}
