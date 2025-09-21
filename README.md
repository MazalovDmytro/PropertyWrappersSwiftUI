# PropertyWrappersSwiftUI

A SwiftUI demo project that showcases the most commonly used **property wrappers** in SwiftUI.  
This project serves as a quick reference and learning tool for iOS developers.  

---

## Included Property Wrappers

- [`@State`](https://developer.apple.com/documentation/swiftui/state)  
  Local mutable state for a view.

- [`@Binding`](https://developer.apple.com/documentation/swiftui/binding)  
  A reference to a piece of state owned by another view.

- [`@ObservedObject`](https://developer.apple.com/documentation/swiftui/observedobject)  
  A wrapper for subscribing to an `ObservableObject` created outside the current view.

- [`@StateObject`](https://developer.apple.com/documentation/swiftui/stateobject)  
  A wrapper for creating and owning an `ObservableObject` inside a view.

- [`@EnvironmentObject`](https://developer.apple.com/documentation/swiftui/environmentobject)  
  Provides access to a shared `ObservableObject` from the environment.

- [`@Environment`](https://developer.apple.com/documentation/swiftui/environment)  
  Access values from the view’s environment, such as color scheme or dismiss actions.

- [`@AppStorage`](https://developer.apple.com/documentation/swiftui/appstorage)  
  A wrapper around `UserDefaults` that updates the UI automatically.

- [`@SceneStorage`](https://developer.apple.com/documentation/swiftui/scenestorage)  
  Stores view state data that is preserved between scene sessions.

- [`@FocusState`](https://developer.apple.com/documentation/swiftui/focusstate)  
  Tracks and controls focus for input fields.

- [`@GestureState`](https://developer.apple.com/documentation/swiftui/gesturestate)  
  Temporary state that updates while a gesture is active.

- [`@Namespace`](https://developer.apple.com/documentation/swiftui/namespace)  
  Used with `matchedGeometryEffect` for smooth view-to-view animations.

- [`@ScaledMetric`](https://developer.apple.com/documentation/swiftui/scaledmetric)  
  Scales numeric values according to the user’s Dynamic Type settings.

- [`@FetchRequest`](https://developer.apple.com/documentation/swiftui/fetchrequest)  
  A wrapper for automatically fetching data from Core Data.

- [`@UIApplicationDelegateAdaptor`](https://developer.apple.com/documentation/swiftui/uiapplicationdelegateadaptor)  
  Integrates an App Delegate with a SwiftUI app.

---

## Purpose

- Provide hands-on examples of SwiftUI property wrappers.
- Act as a reference project for learning and interviews.
- Help developers quickly understand when and how to use each wrapper.

---

Author: [Dmytro Mazalov](https://github.com/MazalovDmytro)
