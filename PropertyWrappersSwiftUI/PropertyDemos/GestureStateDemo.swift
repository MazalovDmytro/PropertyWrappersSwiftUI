//
//  GestureStateDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct GestureStateDemo: View {
    @GestureState private var isPressed = false
    
    var body: some View {
        let longPress = LongPressGesture(minimumDuration: 0.5)
            .updating($isPressed) { value, state, _ in
                state = value
            }
        
        Circle()
            .frame(width: isPressed ? 120 : 80, height: isPressed ? 120 : 80)
            .opacity(isPressed ? 0.6 : 1.0)
            .animation(.easeInOut, value: isPressed)
            .gesture(longPress)
            .padding()
            .navigationTitle("@GestureState")
    }
}
