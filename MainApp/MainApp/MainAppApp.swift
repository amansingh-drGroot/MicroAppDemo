//
//  MainAppApp.swift
//  MainApp
//
//  Created by Aman Singh on 04/01/26.
//

import SwiftUI

#if canImport(FirebaseCore)
import FirebaseCore
#endif

@main
struct MainAppApp: App {
    @StateObject private var registry = MicroAppRegistry.shared
    
    init() {
        // Initialize Firebase if available
        // Note: Make sure to add GoogleService-Info.plist to your project
        #if canImport(FirebaseCore)
        if FirebaseApp.app() == nil {
            FirebaseApp.configure()
        }
        #endif
    }
    
    var body: some Scene {
        WindowGroup {
            DashboardView()
                .environmentObject(registry)
        }
    }
}
