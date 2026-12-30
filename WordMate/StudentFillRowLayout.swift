import SwiftUI

/// 각 항목의 원래 너비에 남는 공간을 똑같이 나눠 더해 한 줄을 채웁니다.
struct StudentFillRowLayout: Layout {
    let spacing: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }
        let natural = sizes.reduce(0) { $0 + $1.width } + totalSpacing(subviews.count)

        return CGSize(
            width: max(natural, proposal.replacingUnspecifiedDimensions(by: CGSize(width: natural, height: 0)).width),
            height: sizes.map(\.height).max() ?? 0
        )
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        guard !subviews.isEmpty else { return }

        let widths = subviews.map { $0.sizeThatFits(.unspecified).width }
        let free = bounds.width - widths.reduce(0, +) - totalSpacing(subviews.count)
        let extra = max(0, free / CGFloat(subviews.count))
        var x = bounds.minX

        for (subview, width) in zip(subviews, widths) {
            subview.place(
                at: CGPoint(x: x, y: bounds.minY),
                proposal: ProposedViewSize(width: width + extra, height: bounds.height)
            )
            x += width + extra + spacing
        }
    }

    private func totalSpacing(_ count: Int) -> CGFloat {
        spacing * CGFloat(max(0, count - 1))
    }
}
