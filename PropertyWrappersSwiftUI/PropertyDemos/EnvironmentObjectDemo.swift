//
//  EnvironmentObjectDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct EnvironmentObjectDemo: View {
    @EnvironmentObject var app: AppModel
    
    var body: some View {
        Form {
            Toggle("Premium", isOn: $app.isPremium)
            TextField("Username", text: $app.username)
            Text("Hello, \(app.username)! Premium: \(app.isPremium.description)")
        }
        .navigationTitle("@EnvironmentObject")
    }
}
