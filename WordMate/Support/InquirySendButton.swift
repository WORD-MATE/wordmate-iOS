import SwiftUI

struct InquirySendButton: View {
    let isEnabled: Bool
    let action: () -> Void

    var body: some View {
        Button("보내기", action: action)
            .buttonStyle(InquiryButtonStyle(
                textColor: isEnabled ? StudentPalette.accentInk : StudentPalette.muted,
                fillColor: isEnabled ? StudentPalette.lime : StudentPalette.selected
            ))
            .disabled(!isEnabled)
    }
}
