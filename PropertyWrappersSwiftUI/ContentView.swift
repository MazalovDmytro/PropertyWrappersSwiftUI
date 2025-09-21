//
//  ContentView.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI

struct Demo: Identifiable {
    let id = UUID()
    let title: String
    let destination: AnyView
}

struct ContentView: View {
    @State private var showOnlyFavorites = false
    
    @Environment(\.colorScheme) private var colorScheme
    
    @Namespace private var nameS
    
    @StateObject private var counterVM = CounterViewModel()
    
    var demos: [Demo] {
        [
            Demo(title: "@State & @Binding", destination: AnyView(StateAndBindingDemo())),
            Demo(title: "@ObservedObject", destination: AnyView(ObservedObjectDemo(vm: PlayerViewModel()))),
            Demo(title: "@StateObject", destination: AnyView(StateObjectDemo())),
            Demo(title: "@EnvironmentObject", destination: AnyView(EnvironmentObjectDemo())),
            Demo(title: "@Environment", destination: AnyView(EnvironmentValuesDemo())),
            Demo(title: "@AppStorage", destination: AnyView(AppStorageDemo())),
            Demo(title: "@SceneStorage", destination: AnyView(SceneStorageDemo())),
            Demo(title: "@FocusState", destination: AnyView(FocusStateDemo())),
            Demo(title: "@GestureState", destination: AnyView(GestureStateDemo())),
            Demo(title: "@Namespace (matchedGeometryEffect)", destination: AnyView(NamespaceDemo())),
            Demo(title: "@ScaledMetric", destination: AnyView(ScaledMetricDemo())),
            Demo(title: "@FetchRequest (Core Data)", destination: AnyView(FetchRequestDemo()))
        ]
    }
    
    var body: some View {
        NavigationView {
            List {
                Section {
                    Toggle("Show only favorites (@State)", isOn: $showOnlyFavorites)
                }
                
                Section(header: Text("Property Wrapper Demos")) {
                    ForEach(demos) { demo in
                        NavigationLink(demo.title) { demo.destination }
                    }
                }
                
                Section(header: Text("Inline small demos")) {
                    HStack {
                        Text("Color scheme from @Environment:")
                        Spacer()
                        Text(colorScheme == .dark ? "Dark" : "Light")
                            .fontWeight(.semibold)
                    }
                    
                    CounterInlineView(vm: counterVM)
                }
            }
            .navigationTitle("PropertyWrappers")
        }
    }
}

struct CounterInlineView: View {
    @ObservedObject var vm: CounterViewModel
    
    var body: some View {
        HStack(spacing: 8) {
            Text("Counter: \(vm.count)")
            Spacer()
            Button("-") { vm.decrement() }
                .buttonStyle(.bordered)
                .controlSize(.large)
                .frame(minWidth: 32, minHeight: 32)
                .allowsHitTesting(true)
            Button("+") { vm.increment() }
                .buttonStyle(.bordered)
                .controlSize(.large)
                .frame(minWidth: 32, minHeight: 32)
                .allowsHitTesting(true)
        }
        .contentShape(Rectangle())
    }
}
