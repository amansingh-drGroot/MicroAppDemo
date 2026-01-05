import SwiftUI

/// Protocol that all microapps must conform to
public protocol MicroApp {
    /// Unique identifier for the microapp
    var id: String { get }
    
    /// Display name for the microapp
    var name: String { get }
    
    /// Icon name (SF Symbol)
    var iconName: String { get }
    
    /// The view to display for this microapp
    var view: AnyView { get }
    
    /// Initialize the microapp
    init()
}

/// Configuration model from Firebase
public struct MicroAppConfig: Codable, Identifiable {
    public let id: String
    public let name: String
    public let iconName: String
    public let isEnabled: Bool
    public let order: Int
    
    public init(id: String, name: String, iconName: String, isEnabled: Bool, order: Int) {
        self.id = id
        self.name = name
        self.iconName = iconName
        self.isEnabled = isEnabled
        self.order = order
    }
}

