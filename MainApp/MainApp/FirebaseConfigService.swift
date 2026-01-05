import Foundation
import MicroAppCore

#if canImport(FirebaseFirestore)
import FirebaseFirestore
#endif

class FirebaseConfigService: ObservableObject {
    #if canImport(FirebaseFirestore)
    private let db = Firestore.firestore()
    #endif
    private let configCollection = "microapp_config"
    
    /// Fetch microapp configuration from Firebase
    func fetchMicroAppConfiguration(completion: @escaping ([MicroAppConfig]) -> Void) {
        #if canImport(FirebaseFirestore)
        db.collection(configCollection).getDocuments { snapshot, error in
            guard let documents = snapshot?.documents else {
                print("Error fetching config: \(error?.localizedDescription ?? "Unknown error")")
                // Return default configuration if Firebase fails
                completion(self.getDefaultConfiguration())
                return
            }
            
            let configs = documents.compactMap { doc -> MicroAppConfig? in
                let data = doc.data()
                guard let id = data["id"] as? String,
                      let name = data["name"] as? String,
                      let iconName = data["iconName"] as? String,
                      let isEnabled = data["isEnabled"] as? Bool,
                      let order = data["order"] as? Int else {
                    return nil
                }
                return MicroAppConfig(
                    id: id,
                    name: name,
                    iconName: iconName,
                    isEnabled: isEnabled,
                    order: order
                )
            }
            
            completion(configs)
        }
        #else
        // If Firebase is not available, return default configuration
        completion(getDefaultConfiguration())
        #endif
    }
    
    /// Default configuration (fallback when Firebase is unavailable)
    private func getDefaultConfiguration() -> [MicroAppConfig] {
        return [
            MicroAppConfig(
                id: "sum-addition",
                name: "Sum Calculator",
                iconName: "plus.circle.fill",
                isEnabled: true,
                order: 1
            )
        ]
    }
    
    /// Listen to real-time updates from Firebase
    func listenToConfigurationUpdates(completion: @escaping ([MicroAppConfig]) -> Void) {
        #if canImport(FirebaseFirestore)
        db.collection(configCollection)
            .addSnapshotListener { snapshot, error in
                guard let documents = snapshot?.documents else {
                    print("Error listening to config: \(error?.localizedDescription ?? "Unknown error")")
                    return
                }
                
                let configs = documents.compactMap { doc -> MicroAppConfig? in
                    let data = doc.data()
                    guard let id = data["id"] as? String,
                          let name = data["name"] as? String,
                          let iconName = data["iconName"] as? String,
                          let isEnabled = data["isEnabled"] as? Bool,
                          let order = data["order"] as? Int else {
                        return nil
                    }
                    return MicroAppConfig(
                        id: id,
                        name: name,
                        iconName: iconName,
                        isEnabled: isEnabled,
                        order: order
                    )
                }
                
                completion(configs)
            }
        #else
        // If Firebase is not available, do nothing
        #endif
    }
}

