//
//  AppStorageDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct AppStorageDemo: View {
    @AppStorage("isPremium") private var isPremium = false
    @AppStorage("launchCount") private var launchCount = 0
    
    var body: some View {
        Form {
            Toggle("isPremium (@AppStorage)", isOn: $isPremium)
            Stepper("launchCount: \(launchCount)", value: $launchCount)
        }
        .navigationTitle("@AppStorage")
    }
}
