import SwiftUI

struct LearningFlashcardIcon: View {
    var size: CGFloat = 24

    var body: some View {
        ZStack(alignment: .topLeading) {
            part("LearningFlashcardVector", width: 8.45, height: 15.02, x: 10.26, y: 6.11)
            part("LearningFlashcardDetail", width: 11.63, height: 17.06, x: 5.44, y: 1.92)
            part("LearningFlashcardMark", width: 1.59, height: 1.98, x: 13.70, y: 9.39)
        }
        .frame(width: size, height: size, alignment: .topLeading)
    }

    private func part(_ name: String, width: CGFloat, height: CGFloat, x: CGFloat, y: CGFloat) -> some View {
        let scale = size / 24
        return Image(name)
            .resizable()
            .frame(width: width * scale, height: height * scale)
            .offset(x: x * scale, y: y * scale)
    }
}

#Preview {
    HStack {
        LearningFlashcardIcon()
        LearningFlashcardIcon(size: 28)
    }
}
