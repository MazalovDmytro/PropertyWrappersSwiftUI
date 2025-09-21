//
//  EnvironmentValuesDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct EnvironmentValuesDemo: View {
    @Environment(\.colorScheme) private var colorScheme
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        VStack(spacing: 12) {
            Text("Color scheme: \(colorScheme == .dark ? "Dark" : "Light")")
            Button("Dismiss (if presented)") { dismiss() }
                .padding(.horizontal, 20)
                .frame(height: 56)
                .glassEffect()
        }
        .padding()
        .navigationTitle("@Environment")
    }
}
