import SwiftUI

struct StudentMenuToggle<Icon: View>: View {
    let title: String
    let subtitle: String
    @Binding var isOn: Bool
    @ViewBuilder let icon: Icon

    var body: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.18)) { isOn.toggle() }
        } label: {
            StudentMenuRow(title: title, subtitle: subtitle) {
                icon
            } trailing: {
                StudentSwitch(isOn: isOn)
            }
        }
        .buttonStyle(.plain)
        .accessibilityElement(children: .ignore)
        .accessibilityLabel(title)
        .accessibilityHint(subtitle)
        .accessibilityValue(isOn ? "켬" : "끔")
        .accessibilityAddTraits(.isButton)
    }
}
