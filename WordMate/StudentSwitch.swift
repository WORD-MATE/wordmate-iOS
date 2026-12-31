import SwiftUI

struct StudentSwitch: View {
    let isOn: Bool

    var body: some View {
        ZStack(alignment: isOn ? .trailing : .leading) {
            Capsule()
                .fill(isOn ? StudentPalette.lime : StudentPalette.selected)
            Circle()
                .fill(Color.white)
                .frame(width: 20, height: 20)
                .padding(.horizontal, 3)
        }
        .frame(width: 44, height: 26)
    }
}
