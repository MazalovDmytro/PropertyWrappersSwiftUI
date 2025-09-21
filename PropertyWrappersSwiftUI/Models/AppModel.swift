//
//  AppModel.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI
import Combine

final class AppModel: ObservableObject {
    @Published var isPremium: Bool = false
    @Published var username: String = "User"
}
