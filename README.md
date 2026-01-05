# MicroAppDemo
# MicroApp Dynamic Dashboard System

This project implements a dynamic microapp system using Swift Package Manager (SPM) that allows you to add features to your iOS app without releasing a new version. Microapps can be enabled/disabled and configured remotely via Firebase.

## Architecture

- **MicroAppCore**: Shared protocol and types that all microapps must conform to
- **SumMicroApp**: Example microapp that performs sum addition
- **MainApp**: Main application with dynamic dashboard that loads microapps based on Firebase configuration

## Project Structure

```
MainApp/
├── MicroAppCore/              # Shared protocol package
│   ├── Package.swift
│   └── Sources/
│       └── MicroAppCore/
│           └── MicroAppProtocol.swift
│
├── SumMicroApp/               # Example sum calculator microapp
│   ├── Package.swift
│   └── Sources/
│       └── SumMicroApp/
│           └── SumMicroApp.swift
│
└── MainApp/                   # Main application
    ├── MainAppApp.swift
    ├── ContentView.swift
    ├── DashboardView.swift
    ├── MicroAppRegistry.swift
    └── FirebaseConfigService.swift
```

## Setup Instructions

### 1. Add SPM Packages to Xcode Project

1. Open `MainApp.xcodeproj` in Xcode
2. Go to **File → Add Package Dependencies...**
3. Click **Add Local...**
4. Add both packages:
   - `MicroAppCore` (path: `./MicroAppCore`)
   - `SumMicroApp` (path: `./SumMicroApp`)

### 2. Add Firebase (Optional but Recommended)

1. In Xcode, go to **File → Add Package Dependencies...**
2. Add Firebase iOS SDK: `https://github.com/firebase/firebase-ios-sdk`
3. Select these products:
   - `FirebaseCore`
   - `FirebaseFirestore`
4. Download `GoogleService-Info.plist` from Firebase Console
5. Add `GoogleService-Info.plist` to your MainApp target

### 3. Configure Firebase Firestore

1. Go to Firebase Console → Firestore Database
2. Create a collection named `microapp_config`
3. Add documents with the following structure:

```json
{
  "id": "sum-addition",
  "name": "Sum Calculator",
  "iconName": "plus.circle.fill",
  "isEnabled": true,
  "order": 1
}
```

**Document Fields:**
- `id` (String): Unique identifier matching the microapp's id
- `name` (String): Display name for the microapp
- `iconName` (String): SF Symbol name for the icon
- `isEnabled` (Boolean): Whether the microapp should be shown
- `order` (Integer): Display order (lower numbers appear first)

### 4. Build and Run

1. Build the project (⌘B)
2. Run the app (⌘R)
3. The dashboard will load microapps based on Firebase configuration

## How It Works

1. **MicroApp Protocol**: All microapps conform to the `MicroApp` protocol, providing:
   - Unique ID
   - Display name
   - Icon (SF Symbol)
   - SwiftUI view

2. **Registry System**: `MicroAppRegistry` manages all available microapps and loads enabled ones from Firebase

3. **Dynamic Dashboard**: `DashboardView` displays microapps in a grid, loading configuration from Firebase in real-time

4. **Firebase Integration**: `FirebaseConfigService` fetches and listens to configuration changes, allowing you to enable/disable microapps without app updates

## Adding New Microapps

### Step 1: Create SPM Package

1. Create a new directory: `NewMicroApp/`
2. Create `Package.swift`:

```swift
// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NewMicroApp",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "NewMicroApp", targets: ["NewMicroApp"])
    ],
    dependencies: [
        .package(path: "../MicroAppCore")
    ],
    targets: [
        .target(
            name: "NewMicroApp",
            dependencies: [
                .product(name: "MicroAppCore", package: "MicroAppCore")
            ]
        )
    ]
)
```

3. Create `Sources/NewMicroApp/NewMicroApp.swift`:

```swift
import SwiftUI
import MicroAppCore

public struct NewMicroApp: MicroApp {
    public var id: String { "new-microapp-id" }
    public var name: String { "New MicroApp" }
    public var iconName: String { "star.fill" }
    
    public init() {}
    
    public var view: AnyView {
        AnyView(NewMicroAppView())
    }
}

struct NewMicroAppView: View {
    var body: some View {
        Text("New MicroApp Content")
    }
}
```

### Step 2: Register in MainApp

Add to `MicroAppRegistry.registerBuiltInMicroApps()`:

```swift
let newApp = NewMicroApp()
availableMicroApps[newApp.id] = newApp
```

### Step 3: Add to Xcode

1. Add the new package as a local dependency
2. Import it in `MicroAppRegistry.swift`

### Step 4: Configure in Firebase

Add a document to `microapp_config` collection with your microapp's ID and configuration.

## Features

✅ **No App Release Required**: Enable/disable microapps via Firebase  
✅ **Real-time Updates**: Changes in Firebase reflect immediately  
✅ **Modular Architecture**: Each microapp is a separate SPM package  
✅ **Type-Safe**: Protocol ensures consistency  
✅ **Scalable**: Easy to add new microapps  

## Fallback Behavior

If Firebase is not configured or unavailable, the system falls back to a default configuration that includes the Sum Calculator microapp.

## Notes

- Microapps must be registered in `MicroAppRegistry` before they can be used
- Firebase configuration determines which microapps are displayed
- The dashboard automatically updates when Firebase configuration changes
- All microapps must conform to the `MicroApp` protocol



# Quick Setup Guide

## Step-by-Step Xcode Configuration

### 1. Add Local SPM Packages

1. Open `MainApp.xcodeproj` in Xcode
2. Select the project in the navigator
3. Select the **MainApp** target
4. Go to **General** tab → **Frameworks, Libraries, and Embedded Content**
5. Click the **+** button
6. Click **Add Local...**
7. Navigate to and select:
   - `MicroAppCore` folder
   - `SumMicroApp` folder
8. Click **Add Package**

Alternatively, you can use:
- **File → Add Package Dependencies...** → **Add Local...**

### 2. Add Package Dependencies to Target

1. Select **MainApp** target
2. Go to **Build Phases** tab
3. Expand **Dependencies**
4. Ensure both packages are listed:
   - `MicroAppCore`
   - `SumMicroApp`

### 3. Import Statements

The following files should have these imports:

**MicroAppRegistry.swift:**
```swift
import MicroAppCore
import SumMicroApp
```

**MainAppApp.swift:**
```swift
#if canImport(FirebaseCore)
import FirebaseCore
#endif
```

**FirebaseConfigService.swift:**
```swift
import MicroAppCore
#if canImport(FirebaseFirestore)
import FirebaseFirestore
#endif
```

### 4. Add Firebase (Optional)

1. **File → Add Package Dependencies...**
2. Enter URL: `https://github.com/firebase/firebase-ios-sdk`
3. Select version (latest recommended)
4. Add products:
   - `FirebaseCore`
   - `FirebaseFirestore`
5. Click **Add Package**

### 5. Configure Firebase

1. Download `GoogleService-Info.plist` from Firebase Console
2. Drag it into your Xcode project (MainApp folder)
3. Make sure "Copy items if needed" is checked
4. Add to MainApp target

### 6. Build and Test

1. Build the project: **⌘B**
2. If you see import errors, clean build folder: **⌘ShiftK**, then **⌘B**
3. Run the app: **⌘R**

## Troubleshooting

### "No such module 'MicroAppCore'"
- Make sure the package is added as a dependency
- Clean build folder (⌘ShiftK) and rebuild
- Check that Package.swift files are in the correct locations

### "No such module 'SumMicroApp'"
- Same as above
- Verify SumMicroApp depends on MicroAppCore correctly

### Firebase Errors
- If Firebase is not set up, the app will use default configuration
- The code includes fallbacks for when Firebase is unavailable
- You can test without Firebase first

### Dashboard Shows Empty
- Check Firebase configuration
- Verify microapp is registered in `MicroAppRegistry`
- Check that `isEnabled: true` in Firebase document

## Testing Without Firebase

The app works without Firebase! It will show the Sum Calculator by default. To test:

1. Don't add Firebase packages
2. Run the app
3. You should see the Sum Calculator microapp

## Next Steps

1. Test the Sum Calculator microapp
2. Set up Firebase Firestore
3. Add configuration documents
4. Create additional microapps following the same pattern

