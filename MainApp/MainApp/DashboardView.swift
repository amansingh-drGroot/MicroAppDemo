import SwiftUI
import MicroAppCore

struct DashboardView: View {
    @StateObject private var registry = MicroAppRegistry.shared
    @StateObject private var firebaseService = FirebaseConfigService()
    @State private var selectedMicroApp: MicroApp?
    @State private var isLoading = true
    
    var body: some View {
        NavigationView {
            ZStack {
                if isLoading {
                    ProgressView("Loading Dashboard...")
                } else {
                    if registry.getEnabledMicroApps().isEmpty {
                        emptyStateView
                    } else {
                        dashboardContent
                    }
                }
            }
            .navigationTitle("Micro Apps Dashboard")
            .onAppear {
                loadConfiguration()
            }
        }
        .sheet(item: Binding(
            get: { selectedMicroApp != nil ? MicroAppWrapper(selectedMicroApp!) : nil },
            set: { if $0 == nil { selectedMicroApp = nil } }
        )) { wrapper in
            NavigationView {
                wrapper.microApp.view
                    .navigationTitle(wrapper.microApp.name)
                    .navigationBarTitleDisplayMode(.inline)
                    .toolbar {
                        ToolbarItem(placement: .navigationBarTrailing) {
                            Button("Done") {
                                selectedMicroApp = nil
                            }
                        }
                    }
            }
        }
    }
    
    private var dashboardContent: some View {
        ScrollView {
            LazyVGrid(columns: [
                GridItem(.flexible()),
                GridItem(.flexible())
            ], spacing: 20) {
                ForEach(registry.getEnabledMicroApps(), id: \.id) { microApp in
                    MicroAppCard(microApp: microApp) {
                        selectedMicroApp = microApp
                    }
                }
            }
            .padding()
        }
    }
    
    private var emptyStateView: some View {
        VStack(spacing: 20) {
            Image(systemName: "app.badge")
                .font(.system(size: 60))
                .foregroundColor(.gray)
            Text("No Micro Apps Available")
                .font(.title2)
                .foregroundColor(.gray)
            Text("Configure microapps in Firebase to see them here")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding()
    }
    
    private func loadConfiguration() {
        isLoading = true
        firebaseService.fetchMicroAppConfiguration { configs in
            DispatchQueue.main.async {
                registry.loadConfiguration(from: configs)
                isLoading = false
            }
        }
        
        // Also listen to real-time updates
        firebaseService.listenToConfigurationUpdates { configs in
            DispatchQueue.main.async {
                registry.loadConfiguration(from: configs)
            }
        }
    }
}

struct MicroAppCard: View {
    let microApp: MicroApp
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            VStack(spacing: 15) {
                Image(systemName: microApp.iconName)
                    .font(.system(size: 50))
                    .foregroundColor(.blue)
                
                Text(microApp.name)
                    .font(.headline)
                    .foregroundColor(.primary)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(15)
            .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// Helper wrapper for sheet presentation
struct MicroAppWrapper: Identifiable {
    let id: String
    let microApp: MicroApp
    
    init(_ microApp: MicroApp) {
        self.microApp = microApp
        self.id = microApp.id
    }
}

