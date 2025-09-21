//
//  PropertyWrappersSwiftUIApp.swift
//  PropertyWrappersSwiftUI
//
//  Created by Dmytro Mazalov on 21.09.2025.
//

import SwiftUI
import CoreData

@main
struct PropertyWrappersSwiftUIApp: App {
    // Demonstrates @UIApplicationDelegateAdaptor
    @UIApplicationDelegateAdaptor(AppDelegate.self) var appDelegate
    
    // Core Data stack with a programmatic model, injected into environment
    let coreData = CoreDataStack.shared
    
    // Global environment object demo
    @StateObject private var appModel = AppModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appModel)
                .environment(\.managedObjectContext, coreData.container.viewContext)
        }
    }
}

// Simple AppDelegate to demonstrate the adaptor
class AppDelegate: NSObject, UIApplicationDelegate {
    func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey : Any]? = nil) -> Bool {
        print("App did finish launching")
        return true
    }
}
