//
//  NamespaceDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct NamespaceDemo: View {
    @Namespace private var ns
    @State private var expanded = false
    
    var body: some View {
        VStack {
            if expanded {
                RoundedRectangle(cornerRadius: 16)
                    .matchedGeometryEffect(id: "card", in: ns)
                    .frame(height: 240)
                    .padding()
            } else {
                RoundedRectangle(cornerRadius: 16)
                    .matchedGeometryEffect(id: "card", in: ns)
                    .frame(width: 120, height: 80)
            }
            Button(expanded ? "Collapse" : "Expand") { withAnimation(.spring()) { expanded.toggle() } }
                .padding(.horizontal, 20)
                .frame(height: 56)
                .glassEffect()
        }
        .navigationTitle("@Namespace")
    }
}
