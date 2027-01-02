import SwiftUI

struct StudentMainProgressBar: View {
    let progress: Double

    var body: some View {
        Capsule()
            .fill(StudentPalette.selected)
            .overlay(alignment: .leading) {
                GeometryReader { proxy in
                    Capsule()
                        .fill(StudentPalette.lime)
                        .frame(width: proxy.size.width * min(max(progress, 0), 1))
                }
            }
            .frame(height: 4)
            .accessibilityHidden(true)
    }
}
