//
//  ScaledMetricDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct ScaledMetricDemo: View {
    @ScaledMetric var iconSize: CGFloat = 24
    
    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "star.fill")
                .resizable()
                .scaledToFit()
                .frame(width: iconSize, height: iconSize)
            Text("Icon scales with Dynamic Type via @ScaledMetric")
                .multilineTextAlignment(.center)
        }
        .padding()
        .navigationTitle("@ScaledMetric")
    }
}
