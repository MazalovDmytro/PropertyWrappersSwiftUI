//
//  StateObjectDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct StateObjectDemo: View {
    @StateObject private var vm = CounterViewModel()
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Count: \(vm.count)")
                .font(.title2)
            HStack {
                Button("-") { vm.decrement() }
                    .frame(width: 56, height: 56)
                    .glassEffect()
                Button("+") { vm.increment() }
                    .frame(width: 56, height: 56)
                    .glassEffect()
            }
        }
        .padding()
        .navigationTitle("@StateObject")
    }
}
