import SwiftUI

struct BattleCapacitySlider: View {
    @Binding var value: Int
    let range: ClosedRange<Int>

    private let thumbSize: CGFloat = 20

    var body: some View {
        GeometryReader { geometry in
            let travel = geometry.size.width - thumbSize
            let fraction = CGFloat(value - range.lowerBound) / CGFloat(range.upperBound - range.lowerBound)

            ZStack(alignment: .leading) {
                Capsule()
                    .fill(StudentPalette.selected)
                    .frame(height: 6)

                Capsule()
                    .fill(StudentPalette.lime)
                    .frame(width: travel * fraction + thumbSize / 2, height: 6)

                Circle()
                    .fill(.white)
                    .strokeBorder(StudentPalette.lime, lineWidth: 3)
                    .frame(width: thumbSize, height: thumbSize)
                    .offset(x: travel * fraction)
            }
            .contentShape(Rectangle())
            .gesture(
                DragGesture(minimumDistance: 0)
                    .onChanged { update(to: $0.location.x, travel: travel) }
            )
        }
        .frame(height: thumbSize)
        .accessibilityElement()
        .accessibilityLabel("최대 인원")
        .accessibilityValue("\(value)명")
        .accessibilityAdjustableAction { direction in
            switch direction {
            case .increment: value = min(value + 1, range.upperBound)
            case .decrement: value = max(value - 1, range.lowerBound)
            @unknown default: break
            }
        }
    }

    private func update(to x: CGFloat, travel: CGFloat) {
        guard travel > 0 else { return }
        let fraction = min(max((x - thumbSize / 2) / travel, 0), 1)
        value = range.lowerBound + Int((fraction * CGFloat(range.upperBound - range.lowerBound)).rounded())
    }
}
