import SwiftUI
import MicroAppCore
import SumMicroApp

/// Registry that manages all available microapps
class MicroAppRegistry: ObservableObject {
    static let shared = MicroAppRegistry()
    
    @Published var availableMicroApps: [String: MicroApp] = [:]
    @Published var enabledMicroApps: [MicroAppConfig] = []
    
    private init() {
        registerBuiltInMicroApps()
    }
    
    /// Register all built-in microapps
    private func registerBuiltInMicroApps() {
        // Register Sum MicroApp
        let sumApp = SumMicroApp()
        availableMicroApps[sumApp.id] = sumApp
        
        // Add more microapps here as you create them
    }
    
    /// Get a microapp by ID
    func getMicroApp(id: String) -> MicroApp? {
        return availableMicroApps[id]
    }
    
    /// Load enabled microapps from Firebase configuration
    func loadConfiguration(from configs: [MicroAppConfig]) {
        enabledMicroApps = configs
            .filter { $0.isEnabled }
            .sorted { $0.order < $1.order }
    }
    
    /// Get all enabled microapps as MicroApp instances
    func getEnabledMicroApps() -> [MicroApp] {
        return enabledMicroApps
            .compactMap { config in
                availableMicroApps[config.id]
            }
    }
}

