//
//  SceneStorageDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct SceneStorageDemo: View {
    @SceneStorage("draftText") private var draft = ""
    @SceneStorage("selectedTab") private var selectedTab = 0
    
    var body: some View {
        VStack {
            Picker("Tab", selection: $selectedTab) {
                Text("One").tag(0)
                Text("Two").tag(1)
            }
            .pickerStyle(.segmented)
            .padding(.bottom, 8)
            
            TextField("Draft survives scene recreation", text: $draft)
                .textFieldStyle(.roundedBorder)
                .padding(.horizontal)
            
            Text("Selected tab: \(selectedTab), draft: \(draft)")
                .padding(.top, 8)
        }
        .padding()
        .navigationTitle("@SceneStorage")
    }
}
