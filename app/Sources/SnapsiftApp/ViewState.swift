import SwiftUI

/// `SwiftUI.State` under a name of our own, used instead of `@State`.
///
/// The macOS 27 SDK also declares `State` as a macro, and its `SwiftUIMacros`
/// plugin ships with Xcode but not with the Command Line Tools. `@State` then
/// fails to expand and every assignment reports "'self' is immutable". The
/// alias names the property wrapper directly, so the build keeps working
/// without Xcode. It is the same type; behaviour does not change.
typealias ViewState<Value> = SwiftUI.State<Value>
