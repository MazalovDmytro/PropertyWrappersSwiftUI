//
//  FocusStateDemo.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

enum LoginField: Hashable {
    case username, password
}

struct FocusStateDemo: View {
    @State private var username = ""
    @State private var password = ""
    @FocusState private var focused: LoginField?
    
    var body: some View {
        Form {
            TextField("Username", text: $username)
                .focused($focused, equals: .username)
                .submitLabel(.next)
                .onSubmit { focused = .password }
            
            SecureField("Password", text: $password)
                .focused($focused, equals: .password)
                .submitLabel(.go)
            
            Button("Focus username") { focused = .username }
            Button("Focus password") { focused = .password }
        }
        .navigationTitle("@FocusState")
    }
}
