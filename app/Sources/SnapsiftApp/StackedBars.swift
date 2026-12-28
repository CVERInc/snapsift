import SwiftUI

/// Fixed bars around the split view, laid out as ordinary stack siblings.
///
/// These used to be `safeAreaInset`s. On macOS 27 the review layout then grew
/// past the window: the group header, photos and status bar were drawn outside
/// the visible area and the detail pane looked empty.
extension View {
    func stackedAbove<Bar: View>(@ViewBuilder _ bar: () -> Bar) -> some View {
        VStack(spacing: 0) { bar(); self }
    }

    func stackedBelow<Bar: View>(@ViewBuilder _ bar: () -> Bar) -> some View {
        VStack(spacing: 0) { self; bar() }
    }
}
