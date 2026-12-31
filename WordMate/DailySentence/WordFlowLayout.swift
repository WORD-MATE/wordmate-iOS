import SwiftUI

/// 단어를 왼쪽부터 놓고, 자리가 모자라면 다음 줄로 넘깁니다.
struct WordFlowLayout: Layout {
    let spacing: CGFloat
    var lineSpacing: CGFloat = 0

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) -> CGSize {
        let width = proposal.width ?? .infinity
        let points = arrange(subviews, width: width)
        let sizes = subviews.map { $0.sizeThatFits(.unspecified) }

        return zip(points, sizes).reduce(.zero) { size, item in
            CGSize(
                width: max(size.width, item.0.x + item.1.width),
                height: max(size.height, item.0.y + item.1.height)
            )
        }
    }

    func placeSubviews(in bounds: CGRect, proposal: ProposedViewSize, subviews: Subviews, cache: inout ()) {
        for (subview, point) in zip(subviews, arrange(subviews, width: bounds.width)) {
            subview.place(at: CGPoint(x: bounds.minX + point.x, y: bounds.minY + point.y), proposal: .unspecified)
        }
    }

    private func arrange(_ subviews: Subviews, width: CGFloat) -> [CGPoint] {
        var x: CGFloat = 0
        var y: CGFloat = 0
        var lineHeight: CGFloat = 0

        return subviews.map { subview in
            let size = subview.sizeThatFits(.unspecified)

            if x > 0, x + size.width > width + 0.5 {
                x = 0
                y += lineHeight + lineSpacing
                lineHeight = 0
            }

            defer {
                x += size.width + spacing
                lineHeight = max(lineHeight, size.height)
            }
            return CGPoint(x: x, y: y)
        }
    }
}
