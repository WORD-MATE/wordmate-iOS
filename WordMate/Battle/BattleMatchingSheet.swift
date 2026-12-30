import SwiftUI

struct BattleMatchingSheet: View {
    let onCancel: () -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StudentSheetTitle("상대를 찾고 있어요")
        }
        .studentSheetSurface()
    }
}
