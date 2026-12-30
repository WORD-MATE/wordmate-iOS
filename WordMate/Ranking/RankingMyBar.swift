import SwiftUI

struct RankingMyBar: View {
    var body: some View {
        RankingRow(entry: .me)
            .padding(.horizontal, 12)
            .background(StudentPalette.selected, in: RoundedRectangle(cornerRadius: 8))
            .padding(.horizontal, 12)
            .padding(.vertical, 6)
            .padding(.top, 1)
            .background(.white)
            .overlay(alignment: .top) {
                StudentPalette.border.frame(height: 1)
            }
    }
}
