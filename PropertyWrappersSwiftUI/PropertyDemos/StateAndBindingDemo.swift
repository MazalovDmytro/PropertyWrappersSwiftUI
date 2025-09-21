//
//  StateAndBindingDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct StateAndBindingDemo: View {
    @State private var isOn = false
    @State private var name = ""
    
    var body: some View {
        Form {
            Toggle("Toggle with @State", isOn: $isOn)
            TextField("Name with @State", text: $name)
            
            BindingChild(isOn: $isOn, text: $name)
        }
        .navigationTitle("@State & @Binding")
    }
}

struct BindingChild: View {
    @Binding var isOn: Bool
    @Binding var text: String
    
    var body: some View {
        Section(header: Text("Child with @Binding")) {
            Toggle("Child can edit parent", isOn: $isOn)
            TextField("Child edits name", text: $text)
            Text("Preview: \(text) • isOn: \(isOn.description)")
        }
    }
}
