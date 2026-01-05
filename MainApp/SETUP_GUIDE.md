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

